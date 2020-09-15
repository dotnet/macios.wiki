#CoreGraphics.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2020-08-13 13:17:14.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2020-08-10 13:40:08.000000000 -0400
@@ -203,7 +203,7 @@
 #define CG_UNAVAILABLE_DESKTOP API_UNAVAILABLE(macos)
 #define CG_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos)
 
-#if defined(CG_LINUX) || defined(TARGET_OS_LINUX)  
+#ifdef CG_BUILDING_CG
 # undef __OSX_AVAILABLE_STARTING
 # undef __OSX_AVAILABLE_BUT_DEPRECATED
 # undef CG_AVAILABLE_STARTING
@@ -211,48 +211,6 @@
 # undef CG_AVAILABLE_BUT_DEPRECATED
 # undef CG_UNAVAILABLE_DESKTOP
 # undef CG_UNAVAILABLE_EMBEDDED
-
-# if defined(__x86_64__)
-    typedef unsigned int    boolean_t;
-# else
-    typedef int        boolean_t;
-# endif
-
-# define CG_OS_VERSION_2020 1
-#else
-# if TARGET_OS_OSX
-#  define CG_OSX_VERSION(v) ((v) > 0 && __MAC_OS_X_VERSION_MAX_ALLOWED >= (v))
-# else
-#  define CG_OSX_VERSION(v) (0)
-#endif
-
-# if TARGET_OS_IPHONE
-#  define CG_IOS_VERSION(v) ((v) > 0 && __IPHONE_OS_VERSION_MIN_REQUIRED >= (v))
-# else
-#  define CG_IOS_VERSION(v) (0)
-# endif
-
-# if TARGET_OS_TV
-#  define CG_TV_VERSION(v) ((v) > 0 && __TV_OS_VERSION_MIN_REQUIRED >= (v))
-# else
-#  define CG_TV_VERSION(v) (0)
-# endif
-
-# if TARGET_OS_WATCH
-#  define CG_WATCH_VERSION(v) ((v) > 0 && __WATCH_OS_VERSION_MIN_REQUIRED >= (v))
-# else
-#  define CG_WATCH_VERSION(v) (0)
-# endif
-
-
-#  define CG_BRIDGE_VERSION(v) (0)
-
-
-# define CG_OS_VERSION_2020 (CG_OSX_VERSION(__MAC_10_16)     || \
-                             CG_IOS_VERSION(__IPHONE_14_0)   || \
-                             CG_TV_VERSION(__TVOS_14_0)      || \
-                             CG_WATCH_VERSION(__WATCHOS_7_0) || \
-                             CG_BRIDGE_VERSION(50000))
 #endif
 
 #ifndef __OSX_AVAILABLE_STARTING
@@ -360,9 +318,7 @@
 # define CG_PRIVATE_EXTERN CG_LOCAL
 #endif
 
-typedef struct  CF_BRIDGED_TYPE(id) CF_BRIDGED_MUTABLE_TYPE(IOSurface) __IOSurface *IOSurfaceRef 
-__attribute__((swift_name("IOSurfaceRef")))
-;
+typedef struct  CF_BRIDGED_TYPE(id) __IOSurface *IOSurfaceRef __attribute__((swift_name("IOSurfaceRef")));
 
 /* 'cg_nullable' will be dropped for new Swift clients. All others get currently the old behavior */
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColor.h	2020-08-21 12:56:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColor.h	2020-08-10 13:40:10.000000000 -0400
@@ -30,17 +30,18 @@
 /* Create a color in the "Generic" gray color space. */
 
 CG_EXTERN CGColorRef  CGColorCreateGenericGray(CGFloat gray, CGFloat alpha)
-  CG_AVAILABLE_STARTING(10.5, 13.0);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* Create a color in the "Generic" RGB color space. */
 
 CG_EXTERN CGColorRef  CGColorCreateGenericRGB(CGFloat red, CGFloat green,
-  CGFloat blue, CGFloat alpha) CG_AVAILABLE_STARTING(10.5, 13.0);
+  CGFloat blue, CGFloat alpha) CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* Create a color in the "Generic" CMYK color space. */
 
 CG_EXTERN CGColorRef  CGColorCreateGenericCMYK(CGFloat cyan, CGFloat magenta,
-  CGFloat yellow, CGFloat black, CGFloat alpha) CG_AVAILABLE_STARTING(10.5, 13.0);
+  CGFloat yellow, CGFloat black, CGFloat alpha)
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* Create a color in the "Generic Gray Gamma 2.2 color space. */
 
@@ -59,7 +60,7 @@
    CF type. */
 
 CG_EXTERN CGColorRef __nullable CGColorGetConstantColor(CFStringRef cg_nullable colorName)
-  CG_AVAILABLE_STARTING(10.5, 14.0);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* Create a color in color space `space' with pattern `pattern' and
    components `components'. `space' must be a pattern color space. */
@@ -138,13 +139,13 @@
 /* Colors in the "Generic" gray color space. */
 
 CG_EXTERN const CFStringRef  kCGColorWhite
-CG_AVAILABLE_STARTING(10.5, 14.0);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 CG_EXTERN const CFStringRef  kCGColorBlack
-  CG_AVAILABLE_STARTING(10.5, 14.0);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 CG_EXTERN const CFStringRef  kCGColorClear
-  CG_AVAILABLE_STARTING(10.5, 14.0);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2020-08-13 13:17:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2020-08-10 13:40:10.000000000 -0400
@@ -42,8 +42,6 @@
 
 CF_ASSUME_NONNULL_BEGIN
 
-#define CG_HDR_BT_2100 1
-
 /* The name of the "Generic" Gray color space. It is a legacy
    color space so use it only if you definitely know that you
    need it. If you need just a reasonable monochrome color space,
@@ -103,8 +101,8 @@
 
 /* The name of the "Generic" L*a*b* color space. This is the same as
  L*a*b* colorspace created by `CGColorSpaceCreateLab' with
- white_point[0.9642, 1.0, 0.8249] (i.e. D50), black_point[0.0, 0.0, 0.0]
- and range [-128, 128, -128, 128]. */
+ white_point[0.9505, 1.0, 1.0890] (i.e. D65), black_point[0.0, 0.0, 0.0]
+ and range [-128, 127, -128, 127]. */
 
 CG_EXTERN const CFStringRef kCGColorSpaceGenericLab
 CG_AVAILABLE_STARTING(10.13, 11.0);
@@ -130,11 +128,14 @@
 CG_EXTERN const CFStringRef kCGColorSpaceExtendedLinearDisplayP3
 CG_AVAILABLE_STARTING(10.14.3, 12.3);
 
-CG_EXTERN const CFStringRef kCGColorSpaceITUR_2100_PQ
-CG_AVAILABLE_STARTING(11.0, 14.0);
+CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ_EOTF
+CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4);
+
+CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ
+CG_AVAILABLE_STARTING(10.15.4, 13.4);
 
-CG_EXTERN const CFStringRef kCGColorSpaceITUR_2100_HLG
-CG_AVAILABLE_STARTING(11.0, 14.0);
+CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ_EOTF
+CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4);
 
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ
 CG_AVAILABLE_STARTING(10.15.4, 13.4);
@@ -142,17 +143,8 @@
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_HLG
 CG_AVAILABLE_STARTING(10.14.6, 12.6);
 
-CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ
-CG_AVAILABLE_BUT_DEPRECATED(10.15.4, 11.0, 13.4, 14.0);   // Use kCGColorSpaceITUR_2100_PQ.
-
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_HLG
-CG_AVAILABLE_BUT_DEPRECATED(10.15.6, 11.0, 12.6, 14.0);   // Use kCGColorSpaceITUR_2100_HLG.
-
-CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ_EOTF
-CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4);
-
-CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ_EOTF
-CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.15.4, 12.6, 13.4); // Use kCGColorSpaceITUR_2100_PQ.
+CG_AVAILABLE_STARTING(10.14.6, 12.6);
 
 /*  The name of the extended sRGB color space.
     The extended sRGB color space allows to specify colors beyond the range of [0.0, 1.0],
@@ -409,12 +401,6 @@
 CGColorSpaceCreateWithPropertyList(CFPropertyListRef plist)
 CG_AVAILABLE_STARTING(10.12, 10.0);
 
-/* Return true if `space' uses extended range [-Inf, +Inf]; false
- otherwise. */
-
-CG_EXTERN bool CGColorSpaceUsesExtendedRange(CGColorSpaceRef space)
-CG_AVAILABLE_STARTING(10.12, 10.0);
-
 
 /* Deprecated functions */
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplay.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplay.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplay.h	2020-08-13 13:17:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplay.h	2020-08-10 13:40:09.000000000 -0400
@@ -5,7 +5,6 @@
 #ifndef CGDIRECTDISPLAY_H_
 #define CGDIRECTDISPLAY_H_
 
-
 #include <CoreFoundation/CFBase.h>
 #include <CoreFoundation/CFAvailability.h>
 #include <stdint.h>
@@ -496,5 +495,4 @@
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
-
 #endif /* CGDIRECTDISPLAY_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h	2020-08-13 13:17:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h	2020-08-10 13:40:09.000000000 -0400
@@ -395,18 +395,6 @@
     uint32_t * __nullable eventTapCount)
     CG_AVAILABLE_STARTING(10.4);
 
-/* Checks whether the current process already has event listening access */
-CG_EXTERN bool CGPreflightListenEventAccess(void) CG_AVAILABLE_STARTING(10.15);
-
-/* Requests event listening access if absent, potentially prompting */
-CG_EXTERN bool CGRequestListenEventAccess(void) CG_AVAILABLE_STARTING(10.15);
-
-/* Checks whether the current process already has event synthesizing access */
-CG_EXTERN bool CGPreflightPostEventAccess(void) CG_AVAILABLE_STARTING(10.15);
-
-/* Requests event synthesizing access if absent, potentially prompting */
-CG_EXTERN bool CGRequestPostEventAccess(void) CG_AVAILABLE_STARTING(10.15);
-
 CF_ASSUME_NONNULL_END
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventTypes.h	2020-08-13 09:32:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventTypes.h	2020-07-01 13:33:56.000000000 -0400
@@ -5,7 +5,6 @@
 #ifndef CGEVENTTYPES_H_
 #define CGEVENTTYPES_H_
 
-
 #include <CoreFoundation/CFBase.h>
 #include <CoreFoundation/CFAvailability.h>
 #include <stdint.h>
@@ -483,5 +482,4 @@
 
 CF_ASSUME_NONNULL_END
 
-
 #endif /* CGEVENTTYPES_H_ */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h	2020-08-21 12:56:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h	2020-08-10 13:40:09.000000000 -0400
@@ -50,7 +50,8 @@
 /* Begin a new page in the PDF context `context'. */
 
 CG_EXTERN void CGPDFContextBeginPage(CGContextRef cg_nullable context,
-  CFDictionaryRef __nullable pageInfo) CG_AVAILABLE_STARTING(10.4, 2.0);
+  CFDictionaryRef __nullable pageInfo)
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* End the current page in the PDF context `context'. */
 
@@ -77,13 +78,15 @@
    the PDF context `context'. */
 
 CG_EXTERN void CGPDFContextAddDestinationAtPoint(CGContextRef cg_nullable context,
-  CFStringRef  name, CGPoint point) CG_AVAILABLE_STARTING(10.4, 2.0);
+  CFStringRef  name, CGPoint point)
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Specify a destination named `name' to jump to when clicking in `rect' of
    the current page of the PDF context `context'. */
 
 CG_EXTERN void CGPDFContextSetDestinationForRect(CGContextRef cg_nullable context,
-  CFStringRef  name, CGRect rect) CG_AVAILABLE_STARTING(10.4, 2.0);
+  CFStringRef  name, CGRect rect)
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /*** Keys for the auxiliary info dictionary or the page info dictionary. ***/ 
 
@@ -98,42 +101,49 @@
    the value of this key must be a CFData containing a CGRect (stored by
    value, not by reference). */
 
-CG_EXTERN const CFStringRef  kCGPDFContextCropBox CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextCropBox
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The bleed box for the document or for a given page. Optional; if present,
    the value of this key must be a CFData containing a CGRect (stored by
    value, not by reference). */
 
-CG_EXTERN const CFStringRef  kCGPDFContextBleedBox CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextBleedBox
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The trim box for the document or for a given page. Optional; if present,
    the value of this key must be a CFData containing a CGRect (stored by
    value, not by reference). */
 
-CG_EXTERN const CFStringRef  kCGPDFContextTrimBox CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextTrimBox
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The art box for the document or for a given page. Optional; if present,
    the value of this key must be a CFData containing a CGRect (stored by
    value, not by reference). */
 
-CG_EXTERN const CFStringRef  kCGPDFContextArtBox CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextArtBox
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /*** Keys for auxiliary info dictionary. ***/
 
 /* The document's title. Optional; if present, the value of this key must be
    a CFString. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextTitle CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextTitle
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The name of the person who created this document. Optional; if present,
    the value of this key must be a CFString. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextAuthor CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextAuthor
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The subject of a document. Optional; if present, the value of this key
    must be a CFString. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextSubject CG_AVAILABLE_STARTING(10.5, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextSubject
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* The keywords for this document. This key is optional. If the value of
    this key is a CFString, the /Keywords entry will be the specified string.
@@ -145,13 +155,15 @@
    strings. The value of this key must be in one of the above forms;
    otherwise, this key is ignored. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextKeywords CG_AVAILABLE_STARTING(10.5, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextKeywords
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* The name of the application that created the original data used to create
    this document. Optional; if present, the value of this key must be a
    CFString. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextCreator CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextCreator
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The "owner password" of the PDF document. If this key is specified, the
    document will be encrypted using the value as the owner password;
@@ -163,7 +175,8 @@
    If the value of this key cannot be represented in ASCII, the document
    will not be created and the creation function will return NULL. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextOwnerPassword CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextOwnerPassword
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The "user password" of the PDF document. If the document is encrypted,
    then the value of this key will be the user password for the document; if
@@ -174,7 +187,8 @@
    If the value of this key cannot be represented in ASCII, the document
    will not be created and the creation function will return NULL. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextUserPassword CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextUserPassword
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Specifies the encryption key length in bits; see Table 3.18 "Entries
    common to all encryption dictionaries", PDF Reference: Adobe PDF version
@@ -183,19 +197,22 @@
    128, inclusive. If this key is absent or invalid, the encryption key
    length defaults to 40 bits. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextEncryptionKeyLength CG_AVAILABLE_STARTING(10.5, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextEncryptionKeyLength
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Used to specify whether the document allows printing when unlocked with
    the user password. The value of this key must be a CFBooleanRef. The
    default value of this key is "kCFBooleanTrue". */
 
-CG_EXTERN const CFStringRef  kCGPDFContextAllowsPrinting CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextAllowsPrinting
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Used to specify whether the document allows copying when unlocked with
    the user password. The value of this key must be a CFBooleanRef. The
    default value of this key is "kCFBooleanTrue". */
 
-CG_EXTERN const CFStringRef  kCGPDFContextAllowsCopying CG_AVAILABLE_STARTING(10.4, 2.0);
+CG_EXTERN const CFStringRef  kCGPDFContextAllowsCopying
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The document's PDF/X output intent. Optional; if present, the value of
    this key must be a CFDictionaryRef. The dictionary is added to the
@@ -204,7 +221,8 @@
    9.10.4 of the PDF 1.4 specification, ISO/DIS 15930-3 document published
    by ISO/TC 130, and Adobe Technical Note #5413. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextOutputIntent CG_AVAILABLE_STARTING(10.4, 14.0);
+CG_EXTERN const CFStringRef  kCGPDFContextOutputIntent
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* The following keys are supported in the output intent dictionary:
 
@@ -212,7 +230,8 @@
    required; the value of this key must be a CFString equal to "GTS_PDFX";
    otherwise, the dictionary is ignored. */
 
-CG_EXTERN const CFStringRef  kCGPDFXOutputIntentSubtype CG_AVAILABLE_STARTING(10.4, 14.0);
+CG_EXTERN const CFStringRef  kCGPDFXOutputIntentSubtype
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXOutputConditionIdentifier ("OutputConditionIdentifier"): A string
    identifying the intended output device or production condition in a
@@ -220,14 +239,16 @@
    key must be a CFString. For best results, the string should be
    representable losslessly in ASCII encoding. */
 
-CG_EXTERN const CFStringRef  kCGPDFXOutputConditionIdentifier CG_AVAILABLE_STARTING(10.4, 14.0);
+CG_EXTERN const CFStringRef  kCGPDFXOutputConditionIdentifier
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXOutputCondition ("OutputCondition"): A text string identifying the
    intended output device or production condition in a human-readable form.
    This key is optional; if present, the value of this key must be a
    CFString. */
 
-CG_EXTERN const CFStringRef  kCGPDFXOutputCondition CG_AVAILABLE_STARTING(10.4, 14.0);
+CG_EXTERN const CFStringRef  kCGPDFXOutputCondition
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXRegistryName ("RegistryName"): A string identifying the registry
    in which the condition designated by `kCGPDFXOutputConditionIdentifier'
@@ -235,7 +256,8 @@
    be a CFString. For best results, the string should be representable
    losslessly in ASCII encoding. */
 
-CG_EXTERN const CFStringRef  kCGPDFXRegistryName CG_AVAILABLE_STARTING(10.4, 14.0);
+CG_EXTERN const CFStringRef  kCGPDFXRegistryName
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXInfo ("Info"): A human-readable text string containing additional
    information about the intended target device or production condition.
@@ -243,7 +265,8 @@
    does not specify a standard production condition; it is optional
    otherwise. If present, the value of this key must be a CFString. */
 
-CG_EXTERN const CFStringRef  kCGPDFXInfo CG_AVAILABLE_STARTING(10.4, 14.0);
+CG_EXTERN const CFStringRef  kCGPDFXInfo
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXDestinationOutputProfile ("DestOutputProfile"): An ICC profile
    stream defining the transformation from the PDF document's source colors
@@ -252,7 +275,8 @@
    condition; it is optional otherwise. If present, the value of this key
    must be a ICC-based CGColorSpaceRef. */
 
-CG_EXTERN const CFStringRef  kCGPDFXDestinationOutputProfile CG_AVAILABLE_STARTING(10.4, 14.0);
+CG_EXTERN const CFStringRef  kCGPDFXDestinationOutputProfile
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* The document's output intents. Optional; if present, the value must be a
    CFArrayRef containing one or more CFDictionaryRefs. The array is added to
@@ -264,28 +288,20 @@
    and `kCGPDFContextOutputIntents' keys are specified, the former is
    ignored. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextOutputIntents CG_AVAILABLE_STARTING(10.4, 14.0);
+CG_EXTERN const CFStringRef  kCGPDFContextOutputIntents
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* The document's access permissions, expressed as a CFNumber. The number is
    defined by ORing together the desired CGPDFAccessPermissions values. */
 
-CG_EXTERN const CFStringRef  kCGPDFContextAccessPermissions CG_AVAILABLE_STARTING(10.13, 11.0);
+CG_EXTERN const CFStringRef  kCGPDFContextAccessPermissions
+  CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* Set the outline in the PDF created by a CGPDFContext (no effect in other types of CGContexts). */
 
 CG_EXTERN void CGPDFContextSetOutline(CGContextRef context, __nullable CFDictionaryRef outline)
   CG_AVAILABLE_STARTING(10.13, 11.0);
 
-/* Output a linearized PDF */
-
-CG_EXTERN const CFStringRef kCGPDFContextCreateLinearizedPDF
-  CG_AVAILABLE_STARTING(11.0, 14.0);
-
-/* Output a PDF that conforms to PDF/A-2u (ISO 19005-2). The value of this key
-   must be a CFBooleanRef. The default value of this key is "kCFBooleanFalse".  */
-
-CG_EXTERN const CFStringRef  kCGPDFContextCreatePDFA CG_AVAILABLE_STARTING(11.0, 14.0);
-
 /* Tagged PDF Authoring */
 
 /* Tagged PDF Authoring is based on the Marked Content and Tagged PDF features defined
@@ -389,23 +405,27 @@
    "...useful when extracting the document’s contents in support of accessibility..."
    This can be used to more precisely control what string is extracted by a user when
    they copy and paste from a document. */
-CG_EXTERN const CGPDFTagProperty _Nonnull kCGPDFTagPropertyActualText CG_AVAILABLE_STARTING(10.15, 13.0);
+CG_EXTERN const CGPDFTagProperty _Nonnull kCGPDFTagPropertyActualText
+  CG_AVAILABLE_STARTING(10.15, 13.0);
 
 /* Alternative text, defined on page 860:
    "An alternate description of the structure element and its children in human-readable form".
    This is typically used for graphical content, like an image. */
-CG_EXTERN const CGPDFTagProperty _Nonnull kCGPDFTagPropertyAlternativeText CG_AVAILABLE_STARTING(10.15, 13.0);
+CG_EXTERN const CGPDFTagProperty _Nonnull kCGPDFTagPropertyAlternativeText
+  CG_AVAILABLE_STARTING(10.15, 13.0);
 
 /* Title, defined on page 859:
    Title of the node in a human-readable form. This should *not* be used for accessibility,
    but can be useful when presenting the structure of a tagged node tree. */
-CG_EXTERN const CGPDFTagProperty _Nonnull kCGPDFTagPropertyTitleText CG_AVAILABLE_STARTING(10.15, 13.0);
+CG_EXTERN const CGPDFTagProperty _Nonnull kCGPDFTagPropertyTitleText
+  CG_AVAILABLE_STARTING(10.15, 13.0);
 
 /* Language of text content, defined on page 860:
    Typically you should use the document's catalog to get its language, but if a section
    of text is not the same language as the document, this may be set and allow you to
    look at what language it is hinting at. */
-CG_EXTERN const CGPDFTagProperty _Nonnull kCGPDFTagPropertyLanguageText CG_AVAILABLE_STARTING(10.15, 13.0);
+CG_EXTERN const CGPDFTagProperty _Nonnull kCGPDFTagPropertyLanguageText
+  CG_AVAILABLE_STARTING(10.15, 13.0);
 
 /* General usage of CGPDFContextBeginTag(...) and CGPDFContextEndTag(...):
  
@@ -420,7 +440,10 @@
    a tag structure tree.
  
  - When saving the context to a file, the file will be authored with marked content sequences in the page's content-
-   stream, as well as the implicitly built tagged structure there. */
+   stream, as well as the implicitly built tagged structure three.
+ - If you would like to associate an annotation with a node, add the annotation to a page as you normally would via
+   CGPDFPageAddAnnotation(...), but within the appropriate push / pop tag call. NOTE: CGPDFPageAddAnnotation is SPI, so
+   we cannot support this publicly. */
 
 /* Sets the current tag to the given tagType with an associated tagProperties dictionary. The previous tag will be pushed
    to a tag-stack. The previous tag can be restored through CGPDFContextEndTag(...). This new tag will record any future
@@ -435,7 +458,8 @@
 
 /* Pop the current tag. Sets the current tag to the previous tag on the tag-stack. If there was no previous tag, then the
    current tag will be set to the root document tag (of type CGPDFTagTypeDocument). */
-CG_EXTERN void CGPDFContextEndTag(CGContextRef _Nonnull context) CG_AVAILABLE_STARTING(10.15, 13.0);
+CG_EXTERN void CGPDFContextEndTag(CGContextRef _Nonnull context)
+  CG_AVAILABLE_STARTING(10.15, 13.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindow.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindow.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindow.h	2020-08-13 13:17:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindow.h	2020-08-10 13:40:10.000000000 -0400
@@ -286,13 +286,6 @@
 /* CFNumberRef encoding appropriate for use with CGWindowBackingType */
 #define kCGWindowBackingCFNumberType kCFNumberSInt32Type
 
-/* Checks whether the current process already has screen capture access */
-CG_EXTERN bool CGPreflightScreenCaptureAccess(void) CG_AVAILABLE_STARTING(10.15);
-
-/* Requests event listening access if absent, potentially prompting */
-CG_EXTERN bool CGRequestScreenCaptureAccess(void) CG_AVAILABLE_STARTING(10.15);
-
-
 CF_ASSUME_NONNULL_END
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes	2020-08-21 04:04:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes	2020-07-01 13:33:06.000000000 -0400
@@ -1,5 +1,6 @@
 ---
 Name: CoreGraphics
+SwiftInferImportAsMember: true
 
 #
 # Global functions
@@ -8,19 +9,14 @@
 # The below are inline functions that are irrelevant due to memberwise inits
 - Name: CGPointMake
   Availability: nonswift
-  SwiftName: CGPoint.init(x:y:)
 - Name: CGSizeMake
   Availability: nonswift
-  SwiftName: CGSize.init(width:height:)
 - Name: CGVectorMake
   Availability: nonswift
-  SwiftName: CGVector.init(dx:dy:)
 - Name: CGRectMake
   Availability: nonswift
-  SwiftName: CGRect.init(x:y:width:height:)
 - Name: CGAffineTransformMake
   Availability: nonswift
-  SwiftName: CGAffineTransform.init(a:b:c:d:tx:ty:)
 # The below are fixups that inference didnt quite do what we wanted, and are
 # pulled over from what used to be in the overlays
 - Name: CGRectIsNull
@@ -47,22 +43,6 @@
   SwiftName: "CGRect.contains(self:_:)"
 - Name: CGRectIntersectsRect
   SwiftName: "CGRect.intersects(self:_:)"
-- Name: CGRectGetMinX
-  SwiftName: getter:CGRect.minX(self:)
-- Name: CGRectGetMidX
-  SwiftName: getter:CGRect.midX(self:)
-- Name: CGRectGetMaxX
-  SwiftName: getter:CGRect.maxX(self:)
-- Name: CGRectGetMinY
-  SwiftName: getter:CGRect.minY(self:)
-- Name: CGRectGetMidY
-  SwiftName: getter:CGRect.midY(self:)
-- Name: CGRectGetMaxY
-  SwiftName: getter:CGRect.maxY(self:)
-- Name: CGRectGetWidth
-  SwiftName: getter:CGRect.width(self:)
-- Name: CGRectGetHeight
-  SwiftName: getter:CGRect.height(self:)
 # The below are not available in Swift
 # FIXME: empty-argument-label pattern is currently failing SILGen
 - Name: CGColorSpaceCreateDeviceGray
@@ -80,7 +60,6 @@
 #   Availability: nonswift
 - Name: CGColorConversionInfoCreateFromListWithArguments
   Availability: nonswift
-  SwiftName: CGColorConversionInfo.init(fromListWithArgumentsOptions:_:_:_:_:)
 
 # The below are attempts at providing better names than inference
 # CGAffineTransform
@@ -137,8 +116,6 @@
   SwiftName: getter:CGContext.alphaInfo(self:)
 - Name: CGBitmapContextCreateImage
   SwiftName: CGContext.makeImage(self:)
-- Name: CGBitmapContextGetBitmapInfo
-  SwiftName: getter:CGContext.bitmapInfo(self:)
 
 # CGColor
 #
@@ -170,61 +147,7 @@
 - Name: CGColorGetComponents
   SwiftName: getter:CGColor.__unsafeComponents(self:)
   SwiftPrivate: true
-- Name: CGColorCreateGenericCMYK
-  SwiftName: CGColor.init(genericCMYKCyan:magenta:yellow:black:alpha:)
-- Name: CGColorCreateGenericGrayGamma2_2
-  SwiftName: CGColor.init(genericGrayGamma2_2Gray:alpha:)
-- Name: CGColorCreateSRGB
-  SwiftName: CGColor.init(srgbRed:green:blue:alpha:)
-- Name: CGColorGetAlpha
-  SwiftName: getter:CGColor.alpha(self:)
-- Name: CGColorGetColorSpace
-  SwiftName: getter:CGColor.colorSpace(self:)
-- Name: CGColorGetNumberOfComponents
-  SwiftName: getter:CGColor.numberOfComponents(self:)
-- Name: CGColorGetPattern
-  SwiftName: getter:CGColor.pattern(self:)
-- Name: CGColorGetTypeID
-  SwiftName: getter:CGColor.typeID()
-- Name: CGColorSpaceCopyICCData
-  SwiftName: CGColorSpace.copyICCData(self:)
-- Name: CGColorSpaceCopyPropertyList
-  SwiftName: CGColorSpace.copyPropertyList(self:)
-- Name: CGColorSpaceCreateCalibratedGray
-  SwiftName: CGColorSpace.init(calibratedGrayWhitePoint:blackPoint:gamma:)
-- Name: CGColorSpaceCreateCalibratedRGB
-  SwiftName: CGColorSpace.init(calibratedRGBWhitePoint:blackPoint:gamma:matrix:)
-- Name: CGColorSpaceCreateICCBased
-  SwiftName: CGColorSpace.init(iccBasedNComponents:range:profile:alternate:)
-- Name: CGColorSpaceCreateIndexed
-  SwiftName: CGColorSpace.init(indexedBaseSpace:last:colorTable:)
-- Name: CGColorSpaceCreateLab
-  SwiftName: CGColorSpace.init(labWhitePoint:blackPoint:range:)
-- Name: CGColorSpaceCreatePattern
-  SwiftName: CGColorSpace.init(patternBaseSpace:)
-- Name: CGColorSpaceCreateWithICCData
-  SwiftName: CGColorSpace.init(iccData:)
-- Name: CGColorSpaceCreateWithPropertyList
-  SwiftName: CGColorSpace.init(propertyListPlist:)
-- Name: CGColorSpaceGetBaseColorSpace
-  SwiftName: getter:CGColorSpace.baseColorSpace(self:)
-- Name: CGColorSpaceGetModel
-  SwiftName: getter:CGColorSpace.model(self:)
-- Name: CGColorSpaceGetNumberOfComponents
-  SwiftName: getter:CGColorSpace.numberOfComponents(self:)
-- Name: CGColorSpaceGetTypeID
-  SwiftName: getter:CGColorSpace.typeID()
-- Name: CGColorSpaceIsHDR
-  SwiftName: CGColorSpace.isHDR(self:)
 
-# CGColorConversionInfo
-#
-- Name: CGColorConversionInfoCreate
-  SwiftName: CGColorConversionInfo.init(src:dst:)
-- Name: CGColorConversionInfoCreateWithOptions
-  SwiftName: CGColorConversionInfo.init(optionsSrc:dst:options:)
-- Name: CGColorConversionInfoGetTypeID
-  SwiftName: getter:CGColorConversionInfo.typeID()
 
 # CGColorSpace
 #
@@ -339,14 +262,14 @@
   SwiftName: CGContext.setStrokeColor(self:cyan:magenta:yellow:black:alpha:)
 - Name: CGContextSetShadowWithColor
   SwiftName: CGContext.setShadow(self:offset:blur:color:)
-- Name: CGContextSetShadow
-  SwiftName: CGContext.setShadow(self:offset:blur:)
+# - Name: CGContextSetShadow
+#   SwiftName: CGContext.setShadow(self:offset:blur:)
 - Name: CGContextSetCharacterSpacing
   SwiftName: CGContext.setCharacterSpacing(self:_:)
 - Name: CGContextSetFontSize
   SwiftName: CGContext.setFontSize(self:_:)
-- Name: CGContextBeginPage
-  SwiftName: CGContext.beginPage(self:mediaBox:)
+# - Name: CGContextBeginPage
+#   SwiftName: CGContext.beginPage(self:mediaBox:)
 - Name: CGContextSetShouldAntialias
   SwiftName: CGContext.setShouldAntialias(self:_:)
 - Name: CGContextSetAllowsAntialiasing
@@ -473,24 +396,14 @@
 #   SwiftName: CGDataConsumer.init(data:)
 
 # CGDataProvider
-- Name: CGDataProviderCreateWithData
-  SwiftName: CGDataProvider.init(dataInfo:data:size:releaseData:)
-- Name: CGDataProviderCreateWithCFData
-  SwiftName: CGDataProvider.init(data:)
-- Name: CGDataProviderCreateWithURL
-  SwiftName: CGDataProvider.init(url:)
+# - Name: CGDataProviderCreateWithData
+#   SwiftName: CGDataProvider.init(dataInfo:data:size:releaseData:)
+# - Name: CGDataProviderCreateWithCFData
+#   SwiftName: CGDataProvider.init(data:)
+# - Name: CGDataProviderCreateWithURL
+#   SwiftName: CGDataProvider.init(url:)
 - Name: CGDataProviderCopyData
   SwiftName: getter:CGDataProvider.data(self:)
-- Name: CGDataProviderGetTypeID
-  SwiftName: getter:CGDataProvider.typeID()
-- Name: CGDataProviderCreateSequential
-  SwiftName: CGDataProvider.init(sequentialInfo:callbacks:)
-- Name: CGDataProviderCreateDirect
-  SwiftName: CGDataProvider.init(directInfo:size:callbacks:)
-- Name: CGDataProviderCreateWithFilename
-  SwiftName: CGDataProvider.init(filename:)
-- Name: CGDataProviderGetInfo
-  SwiftName: getter:CGDataProvider.info(self:)
 
 # CGDirectDisplay
 - Name: CGDisplayModeCopyPixelEncoding
@@ -585,48 +498,6 @@
   SwiftName: CGImage.masking(self:_:)
 - Name: CGImageIsMask
   SwiftName: getter:CGImage.isMask(self:)
-- Name: CGImageGetTypeID
-  SwiftName: getter:CGImage.typeID()
-- Name: CGImageCreate
-  SwiftName: CGImage.init(width:height:bitsPerComponent:bitsPerPixel:bytesPerRow:space:bitmapInfo:provider:decode:shouldInterpolate:intent:)
-- Name: CGImageMaskCreate
-  SwiftName: CGImage.init(maskWidth:height:bitsPerComponent:bitsPerPixel:bytesPerRow:provider:decode:shouldInterpolate:)
-- Name: CGImageCreateWithJPEGDataProvider
-  SwiftName: CGImage.init(jpegDataProviderSource:decode:shouldInterpolate:intent:)
-- Name: CGImageCreateWithPNGDataProvider
-  SwiftName: CGImage.init(pngDataProviderSource:decode:shouldInterpolate:intent:)
-- Name: CGImageGetWidth
-  SwiftName: getter:CGImage.width(self:)
-- Name: CGImageGetHeight
-  SwiftName: getter:CGImage.height(self:)
-- Name: CGImageGetBitsPerComponent
-  SwiftName: getter:CGImage.bitsPerComponent(self:)
-- Name: CGImageGetBitsPerPixel
-  SwiftName: getter:CGImage.bitsPerPixel(self:)
-- Name: CGImageGetBytesPerRow
-  SwiftName: getter:CGImage.bytesPerRow(self:)
-- Name: CGImageGetColorSpace
-  SwiftName: getter:CGImage.colorSpace(self:)
-- Name: CGImageGetAlphaInfo
-  SwiftName: getter:CGImage.alphaInfo(self:)
-- Name: CGImageGetDataProvider
-  SwiftName: getter:CGImage.dataProvider(self:)
-- Name: CGImageGetDecode
-  SwiftName: getter:CGImage.decode(self:)
-- Name: CGImageGetShouldInterpolate
-  SwiftName: getter:CGImage.shouldInterpolate(self:)
-- Name: CGImageGetRenderingIntent
-  SwiftName: getter:CGImage.renderingIntent(self:)
-- Name: CGImageGetBitmapInfo
-  SwiftName: getter:CGImage.bitmapInfo(self:)
-- Name: CGImageGetByteOrderInfo
-  SwiftName: getter:CGImage.byteOrderInfo(self:)
-- Name: CGImageGetPixelFormatInfo
-  SwiftName: getter:CGImage.pixelFormatInfo(self:)
-- Name: CGImageGetUTType
-  SwiftName: getter:CGImage.utType(self:)
-- Name: CGWindowListCreateImageFromArray
-  SwiftName: CGImage.init(windowListFromArrayScreenBounds:windowArray:imageOption:)
 # These are hidden so we can improve them further in the SDK overlay
 - Name: CGImageCreateWithMaskingColors
   # replaced by a version that takes an array instead of UnsafePointer
@@ -775,394 +646,6 @@
   SwiftName: CGMutablePath.__addPath(self:transform:path:)
   SwiftPrivate: true
 
-# CGPattern
-- Name: CGPatternGetTypeID
-  SwiftName: getter:CGPattern.typeID()
-- Name: CGPatternCreate
-  SwiftName: CGPattern.init(info:bounds:matrix:xStep:yStep:tiling:isColored:callbacks:)
-
-# CGFont
-- Name: CGFontGetTypeID
-  SwiftName: getter:CGFont.typeID()
-- Name: CGFontCreateWithPlatformFont
-  SwiftName: CGFont.init(platformFontPlatformFontReference:)
-- Name: CGFontGetNumberOfGlyphs
-  SwiftName: getter:CGFont.numberOfGlyphs(self:)
-- Name: CGFontGetUnitsPerEm
-  SwiftName: getter:CGFont.unitsPerEm(self:)
-- Name: CGFontGetAscent
-  SwiftName: getter:CGFont.ascent(self:)
-- Name: CGFontGetDescent
-  SwiftName: getter:CGFont.descent(self:)
-- Name: CGFontGetLeading
-  SwiftName: getter:CGFont.leading(self:)
-- Name: CGFontGetCapHeight
-  SwiftName: getter:CGFont.capHeight(self:)
-- Name: CGFontGetXHeight
-  SwiftName: getter:CGFont.xHeight(self:)
-- Name: CGFontGetFontBBox
-  SwiftName: getter:CGFont.fontBBox(self:)
-- Name: CGFontGetItalicAngle
-  SwiftName: getter:CGFont.italicAngle(self:)
-- Name: CGFontGetStemV
-  SwiftName: getter:CGFont.stemV(self:)
-- Name: CGFontGetGlyphAdvances
-  SwiftName: CGFont.getGlyphAdvances(self:glyphs:count:advances:)
-- Name: CGFontGetGlyphBBoxes
-  SwiftName: CGFont.getGlyphBBoxes(self:glyphs:count:bboxes:)
-- Name: CGFontGetGlyphWithGlyphName
-  SwiftName: CGFont.getGlyphWithGlyphName(self:name:)
-- Name: CGFontCanCreatePostScriptSubset
-  SwiftName: CGFont.canCreatePostScriptSubset(self:_:)
-- Name: CGFontCreatePostScriptSubset
-  SwiftName: CGFont.createPostScriptSubset(self:subsetName:format:glyphs:count:encoding:)
-- Name: CGFontCreatePostScriptEncoding
-  SwiftName: CGFont.createPostScriptEncoding(self:encoding:)
-
-# CGGradient
-- Name: CGGradientGetTypeID
-  SwiftName: getter:CGGradient.typeID()
-- Name: CGGradientCreateWithColors
-  SwiftName: CGGradient.init(colorsSpace:colors:locations:)
-
-# CGPath
-- Name: CGPathGetTypeID
-  SwiftName: getter:CGPath.typeID()
-- Name: CGPathCreateMutable
-  SwiftName: CGMutablePath.init()
-- Name: CGPathCreateWithRect
-  SwiftName: CGPath.init(rect:transform:)
-- Name: CGPathCreateWithEllipseInRect
-  SwiftName: CGPath.init(ellipseIn:transform:)
-- Name: CGPathCreateWithRoundedRect
-  SwiftName: CGPath.init(roundedRect:cornerWidth:cornerHeight:transform:)
-- Name: CGPathCloseSubpath
-  SwiftName: CGMutablePath.closeSubpath(self:)
-- Name: CGPathIsRect
-  SwiftName: CGPath.isRect(self:_:)
-- Name: CGPathGetCurrentPoint
-  SwiftName: getter:CGPath.currentPoint(self:)
-- Name: CGPathGetBoundingBox
-  SwiftName: getter:CGPath.boundingBox(self:)
-- Name: CGPathApply
-  SwiftName: CGPath.apply(self:info:function:)
-- Name: CGPathApplyWithBlock
-  SwiftName: CGPath.applyWithBlock(self:_:)
-
-# CGPDFPage
-- Name: CGPDFPageGetDocument
-  SwiftName: getter:CGPDFPage.document(self:)
-- Name: CGPDFPageGetPageNumber
-  SwiftName: getter:CGPDFPage.pageNumber(self:)
-- Name: CGPDFPageGetBoxRect
-  SwiftName: CGPDFPage.getBoxRect(self:_:)
-- Name: CGPDFPageGetRotationAngle
-  SwiftName: getter:CGPDFPage.rotationAngle(self:)
-- Name: CGPDFPageGetDrawingTransform
-  SwiftName: CGPDFPage.getDrawingTransform(self:_:rect:rotate:preserveAspectRatio:)
-- Name: CGPDFPageGetDictionary
-  SwiftName: getter:CGPDFPage.dictionary(self:)
-- Name: CGPDFPageGetTypeID
-  SwiftName: getter:CGPDFPage.typeID()
-
-# CGPDFDocument
-- Name: CGPDFDocumentGetVersion
-  SwiftName: CGPDFDocument.getVersion(self:majorVersion:minorVersion:)
-- Name: CGPDFDocumentGetNumberOfPages
-  SwiftName: getter:CGPDFDocument.numberOfPages(self:)
-- Name: CGPDFDocumentGetCatalog
-  SwiftName: getter:CGPDFDocument.catalog(self:)
-- Name: CGPDFDocumentGetInfo
-  SwiftName: getter:CGPDFDocument.info(self:)
-- Name: CGPDFDocumentGetTypeID
-  SwiftName: getter:CGPDFDocument.typeID()
-- Name: CGPDFDocumentGetOutline
-  SwiftName: getter:CGPDFDocument.outline(self:)
-- Name: CGPDFDocumentGetAccessPermissions
-  SwiftName: getter:CGPDFDocument.accessPermissions(self:)
-- Name: CGPDFDocumentGetMediaBox
-  SwiftName: CGPDFDocument.getMediaBox(self:page:)
-- Name: CGPDFDocumentGetCropBox
-  SwiftName: CGPDFDocument.getCropBox(self:page:)
-- Name: CGPDFDocumentGetBleedBox
-  SwiftName: CGPDFDocument.getBleedBox(self:page:)
-- Name: CGPDFDocumentGetTrimBox
-  SwiftName: CGPDFDocument.getTrimBox(self:page:)
-- Name: CGPDFDocumentGetArtBox
-  SwiftName: CGPDFDocument.getArtBox(self:page:)
-- Name: CGPDFDocumentGetRotationAngle
-  SwiftName: CGPDFDocument.getRotationAngle(self:page:)
-
-# CGFunction
-- Name: CGFunctionGetTypeID
-  SwiftName: getter:CGFunction.typeID()
-- Name: CGFunctionCreate
-  SwiftName: CGFunction.init(info:domainDimension:domain:rangeDimension:range:callbacks:)
-
-# CGShading
-- Name: CGShadingGetTypeID
-  SwiftName: getter:CGShading.typeID()
-- Name: CGShadingCreateAxial
-  SwiftName: CGShading.init(axialSpace:start:end:function:extendStart:extendEnd:)
-- Name: CGShadingCreateRadial
-  SwiftName: CGShading.init(radialSpace:start:startRadius:end:endRadius:function:extendStart:extendEnd:)
-
-# CGContext
-- Name: CGContextGetTypeID
-  SwiftName: getter:CGContext.typeID()
-- Name: CGContextGetCTM
-  SwiftName: getter:CGContext.ctm(self:)
-- Name: CGContextSaveGState
-  SwiftName: CGContext.saveGState(self:)
-- Name: CGContextRestoreGState
-  SwiftName: CGContext.restoreGState(self:)
-- Name: CGContextSetLineCap
-  SwiftName: CGContext.setLineCap(self:_:)
-- Name: CGContextSetLineJoin
-  SwiftName: CGContext.setLineJoin(self:_:)
-- Name: CGContextSetBlendMode
-  SwiftName: CGContext.setBlendMode(self:_:)
-- Name: CGContextBeginPath
-  SwiftName: CGContext.beginPath(self:)
-- Name: CGContextClosePath
-  SwiftName: CGContext.closePath(self:)
-- Name: CGContextAddRect
-  SwiftName: CGContext.addRect(self:_:)
-- Name: CGContextAddPath
-  SwiftName: CGContext.addPath(self:_:)
-- Name: CGContextReplacePathWithStrokedPath
-  SwiftName: CGContext.replacePathWithStrokedPath(self:)
-- Name: CGContextStrokePath
-  SwiftName: CGContext.strokePath(self:)
-- Name: CGContextResetClip
-  SwiftName: CGContext.resetClip(self:)
-- Name: CGContextSetFillColorSpace
-  SwiftName: CGContext.setFillColorSpace(self:_:)
-- Name: CGContextSetStrokeColorSpace
-  SwiftName: CGContext.setStrokeColorSpace(self:_:)
-- Name: CGContextSetRenderingIntent
-  SwiftName: CGContext.setRenderingIntent(self:_:)
-- Name: CGContextGetInterpolationQuality
-  SwiftName: getter:CGContext.interpolationQuality(self:)
-- Name: CGContextSetInterpolationQuality
-  SwiftName: setter:CGContext.interpolationQuality(self:_:)
-- Name: CGContextDrawLinearGradient
-  SwiftName: CGContext.drawLinearGradient(self:_:start:end:options:)
-- Name: CGContextDrawRadialGradient
-  SwiftName: CGContext.drawRadialGradient(self:_:startCenter:startRadius:endCenter:endRadius:options:)
-- Name: CGContextDrawShading
-  SwiftName: CGContext.drawShading(self:_:)
-- Name: CGContextSetTextMatrix
-  SwiftName: setter:CGContext.textMatrix(self:_:)
-- Name: CGContextGetTextMatrix
-  SwiftName: getter:CGContext.textMatrix(self:)
-- Name: CGContextSetTextDrawingMode
-  SwiftName: CGContext.setTextDrawingMode(self:_:)
-- Name: CGContextSetFont
-  SwiftName: CGContext.setFont(self:_:)
-- Name: CGContextDrawPDFPage
-  SwiftName: CGContext.drawPDFPage(self:_:)
-- Name: CGContextEndPage
-  SwiftName: CGContext.endPage(self:)
-- Name: CGContextFlush
-  SwiftName: CGContext.flush(self:)
-- Name: CGContextSynchronize
-  SwiftName: CGContext.synchronize(self:)
-- Name: CGContextEndTransparencyLayer
-  SwiftName: CGContext.endTransparencyLayer(self:)
-- Name: CGContextGetUserSpaceToDeviceSpaceTransform
-  SwiftName: getter:CGContext.userSpaceToDeviceSpaceTransform(self:)
-- Name: CGContextSelectFont
-  SwiftName: CGContext.selectFont(self:name:size:textEncoding:)
-- Name: CGContextShowText
-  SwiftName: CGContext.showText(self:string:length:)
-- Name: CGContextShowTextAtPoint
-  SwiftName: CGContext.showTextAtPoint(self:x:y:string:length:)
-- Name: CGContextShowGlyphs
-  SwiftName: CGContext.showGlyphs(self:g:count:)
-- Name: CGContextShowGlyphsAtPoint
-  SwiftName: CGContext.showGlyphsAtPoint(self:x:y:glyphs:count:)
-- Name: CGContextShowGlyphsWithAdvances
-  SwiftName: CGContext.showGlyphsWithAdvances(self:glyphs:advances:count:)
-- Name: CGContextDrawPDFDocument
-  SwiftName: CGContext.drawPDFDocument(self:_:document:page:)
-
-# CGDataConsumer
-- Name: CGDataConsumerGetTypeID
-  SwiftName: getter:CGDataConsumer.typeID()
-- Name: CGDataConsumerCreate
-  SwiftName: CGDataConsumer.init(info:cbks:)
-- Name: CGDataConsumerCreateWithURL
-  SwiftName: CGDataConsumer.init(url:)
-- Name: CGDataConsumerCreateWithCFData
-  SwiftName: CGDataConsumer.init(data:)
-
-# CGLayer
-- Name: CGLayerGetSize
-  SwiftName: getter:CGLayer.size(self:)
-- Name: CGLayerGetContext
-  SwiftName: getter:CGLayer.context(self:)
-- Name: CGLayerGetTypeID
-  SwiftName: getter:CGLayer.typeID()
-
-# CGPDFTagType
-- Name: CGPDFTagTypeGetName
-  SwiftName: getter:CGPDFTagType.name(self:)
-
-# CGDisplayMode
-- Name: CGDisplayModeGetWidth
-  SwiftName: getter:CGDisplayMode.width(self:)
-- Name: CGDisplayModeGetHeight
-  SwiftName: getter:CGDisplayMode.height(self:)
-- Name: CGDisplayModeGetRefreshRate
-  SwiftName: getter:CGDisplayMode.refreshRate(self:)
-- Name: CGDisplayModeGetIOFlags
-  SwiftName: getter:CGDisplayMode.ioFlags(self:)
-- Name: CGDisplayModeGetIODisplayModeID
-  SwiftName: getter:CGDisplayMode.ioDisplayModeID(self:)
-- Name: CGDisplayModeIsUsableForDesktopGUI
-  SwiftName: CGDisplayMode.isUsableForDesktopGUI(self:)
-- Name: CGDisplayModeGetTypeID
-  SwiftName: getter:CGDisplayMode.typeID()
-- Name: CGDisplayModeGetPixelWidth
-  SwiftName: getter:CGDisplayMode.pixelWidth(self:)
-- Name: CGDisplayModeGetPixelHeight
-  SwiftName: getter:CGDisplayMode.pixelHeight(self:)
-
-# CGDisplayStreamUpdate
-- Name: CGDisplayStreamUpdateGetTypeID
-  SwiftName: getter:CGDisplayStreamUpdate.typeID()
-- Name: CGDisplayStreamUpdateGetRects
-  SwiftName: CGDisplayStreamUpdate.getRects(self:_:rectCount:)
-- Name: CGDisplayStreamUpdateCreateMergedUpdate
-  SwiftName: CGDisplayStreamUpdate.init(mergedUpdateFirstUpdate:secondUpdate:)
-- Name: CGDisplayStreamUpdateGetMovedRectsDelta
-  SwiftName: CGDisplayStreamUpdate.getMovedRectsDelta(self:dx:dy:)
-- Name: CGDisplayStreamUpdateGetDropCount
-  SwiftName: getter:CGDisplayStreamUpdate.dropCount(self:)
-
-# CGDisplayStream
-- Name: CGDisplayStreamGetTypeID
-  SwiftName: getter:CGDisplayStream.typeID()
-- Name: CGDisplayStreamCreate
-  SwiftName: CGDisplayStream.init(display:outputWidth:outputHeight:pixelFormat:properties:handler:)
-- Name: CGDisplayStreamCreateWithDispatchQueue
-  SwiftName: CGDisplayStream.init(dispatchQueueDisplay:outputWidth:outputHeight:pixelFormat:properties:queue:handler:)
-- Name: CGDisplayStreamStart
-  SwiftName: CGDisplayStream.start(self:)
-- Name: CGDisplayStreamStop
-  SwiftName: CGDisplayStream.stop(self:)
-- Name: CGDisplayStreamGetRunLoopSource
-  SwiftName: getter:CGDisplayStream.runLoopSource(self:)
-
-# CGEvent
-- Name: CGEventGetTypeID
-  SwiftName: getter:CGEvent.typeID()
-- Name: CGEventCreate
-  SwiftName: CGEvent.init(source:)
-- Name: CGEventCreateMouseEvent
-  SwiftName: CGEvent.init(mouseEventSource:mouseType:mouseCursorPosition:mouseButton:)
-- Name: CGEventCreateKeyboardEvent
-  SwiftName: CGEvent.init(keyboardEventSource:virtualKey:keyDown:)
-- Name: CGEventCreateScrollWheelEvent2
-  SwiftName: CGEvent.init(scrollWheelEvent2Source:units:wheelCount:wheel1:wheel2:wheel3:)
-- Name: CGEventSetSource
-  SwiftName: CGEvent.setSource(self:_:)
-- Name: CGEventGetType
-  SwiftName: getter:CGEvent.type(self:)
-- Name: CGEventSetType
-  SwiftName: setter:CGEvent.type(self:_:)
-- Name: CGEventGetTimestamp
-  SwiftName: getter:CGEvent.timestamp(self:)
-- Name: CGEventSetTimestamp
-  SwiftName: setter:CGEvent.timestamp(self:_:)
-- Name: CGEventGetLocation
-  SwiftName: getter:CGEvent.location(self:)
-- Name: CGEventGetUnflippedLocation
-  SwiftName: getter:CGEvent.unflippedLocation(self:)
-- Name: CGEventSetLocation
-  SwiftName: setter:CGEvent.location(self:_:)
-- Name: CGEventGetFlags
-  SwiftName: getter:CGEvent.flags(self:)
-- Name: CGEventSetFlags
-  SwiftName: setter:CGEvent.flags(self:_:)
-- Name: CGEventKeyboardGetUnicodeString
-  SwiftName: CGEvent.keyboardGetUnicodeString(self:maxStringLength:actualStringLength:unicodeString:)
-- Name: CGEventKeyboardSetUnicodeString
-  SwiftName: CGEvent.keyboardSetUnicodeString(self:stringLength:unicodeString:)
-- Name: CGEventGetIntegerValueField
-  SwiftName: CGEvent.getIntegerValueField(self:_:)
-- Name: CGEventSetIntegerValueField
-  SwiftName: CGEvent.setIntegerValueField(self:_:value:)
-- Name: CGEventGetDoubleValueField
-  SwiftName: CGEvent.getDoubleValueField(self:_:)
-- Name: CGEventSetDoubleValueField
-  SwiftName: CGEvent.setDoubleValueField(self:_:value:)
-- Name: CGEventTapCreate
-  SwiftName: CGEvent.tapCreate(tap:place:options:eventsOfInterest:callback:userInfo:)
-- Name: CGEventTapCreateForPSN
-  SwiftName: CGEvent.tapCreateForPSN(processSerialNumber:place:options:eventsOfInterest:callback:userInfo:)
-- Name: CGEventTapCreateForPid
-  SwiftName: CGEvent.tapCreateForPid(pid:place:options:eventsOfInterest:callback:userInfo:)
-- Name: CGEventTapEnable
-  SwiftName: CGEvent.tapEnable(tap:enable:)
-- Name: CGEventTapIsEnabled
-  SwiftName: CGEvent.tapIsEnabled(tap:)
-- Name: CGEventTapPostEvent
-  SwiftName: CGEvent.tapPostEvent(_:self:)
-- Name: CGEventPost
-  SwiftName: CGEvent.post(tap:self:)
-- Name: CGEventPostToPSN
-  SwiftName: CGEvent.postToPSN(processSerialNumber:self:)
-
-# CGEventSource
-- Name: CGEventSourceGetTypeID
-  SwiftName: getter:CGEventSource.typeID()
-- Name: CGEventSourceCreate
-  SwiftName: CGEventSource.init(stateID:)
-- Name: CGEventSourceGetKeyboardType
-  SwiftName: getter:CGEventSource.keyboardType(self:)
-- Name: CGEventSourceSetKeyboardType
-  SwiftName: setter:CGEventSource.keyboardType(self:_:)
-- Name: CGEventSourceGetPixelsPerLine
-  SwiftName: getter:CGEventSource.pixelsPerLine(self:)
-- Name: CGEventSourceSetPixelsPerLine
-  SwiftName: setter:CGEventSource.pixelsPerLine(self:_:)
-- Name: CGEventSourceGetSourceStateID
-  SwiftName: getter:CGEventSource.sourceStateID(self:)
-- Name: CGEventSourceButtonState
-  SwiftName: CGEventSource.buttonState(_:button:)
-- Name: CGEventSourceKeyState
-  SwiftName: CGEventSource.keyState(_:key:)
-- Name: CGEventSourceFlagsState
-  SwiftName: CGEventSource.flagsState(_:)
-- Name: CGEventSourceSecondsSinceLastEventType
-  SwiftName: CGEventSource.secondsSinceLastEventType(_:eventType:)
-- Name: CGEventSourceCounterForEventType
-  SwiftName: CGEventSource.counterForEventType(_:eventType:)
-- Name: CGEventSourceSetUserData
-  SwiftName: setter:CGEventSource.userData(self:_:)
-- Name: CGEventSourceGetUserData
-  SwiftName: getter:CGEventSource.userData(self:)
-- Name: CGEventSourceSetLocalEventsFilterDuringSuppressionState
-  SwiftName: CGEventSource.setLocalEventsFilterDuringSuppressionState(self:_:state:)
-- Name: CGEventSourceGetLocalEventsFilterDuringSuppressionState
-  SwiftName: CGEventSource.getLocalEventsFilterDuringSuppressionState(self:_:)
-- Name: CGEventSourceSetLocalEventsSuppressionInterval
-  SwiftName: setter:CGEventSource.localEventsSuppressionInterval(self:_:)
-- Name: CGEventSourceGetLocalEventsSuppressionInterval
-  SwiftName: getter:CGEventSource.localEventsSuppressionInterval(self:)
-
-# CGPSConverter
-- Name: CGPSConverterCreate
-  SwiftName: CGPSConverter.init(info:callbacks:options:)
-- Name: CGPSConverterConvert
-  SwiftName: CGPSConverter.convert(self:_:consumer:options:)
-- Name: CGPSConverterAbort
-  SwiftName: CGPSConverter.abort(self:)
-- Name: CGPSConverterGetTypeID
-  SwiftName: getter:CGPSConverter.typeID()
-
 #
 # Global variables
 #
@@ -1171,29 +654,19 @@
 # reason.
 - Name: CGPointZero
   Availability: nonswift
-  SwiftName: CGPoint.zero
 - Name: CGSizeZero
   Availability: nonswift
-  SwiftName: CGSize.zero
 - Name: CGVectorZero
   Availability: nonswift
 - Name: CGRectZero
   Availability: nonswift
-  SwiftName: CGRect.zero
 - Name: CGAffineTransformIdentity
   Availability: nonswift
-  SwiftName: CGAffineTransform.identity
-- Name: CGRectNull
-  SwiftName: CGRect.null
-- Name: CGRectInfinite
-  SwiftName: CGRect.infinite
 # The below are not available in Swift
 - Name: kCGColorSpaceGenericGray
   Availability: nonswift
-  SwiftName: CGColorSpace.genericGray
 - Name: kCGColorSpaceGenericRGB
   Availability: nonswift
-  SwiftName: CGColorSpace.genericRGB
 - Name: kCGColorSpaceSRGB
   SwiftName: CGColorSpace.sRGB
 # These are actual constant colors, not color names, in the overlay
@@ -1206,100 +679,6 @@
 - Name: kCGColorClear
   SwiftName: CGColor.__clearColorName
   SwiftPrivate: true
-- Name: kCGColorSpaceGenericCMYK
-  SwiftName: CGColorSpace.genericCMYK
-- Name: kCGColorSpaceDisplayP3
-  SwiftName: CGColorSpace.displayP3
-- Name: kCGColorSpaceGenericRGBLinear
-  SwiftName: CGColorSpace.genericRGBLinear
-- Name: kCGColorSpaceAdobeRGB1998
-  SwiftName: CGColorSpace.adobeRGB1998
-- Name: kCGColorSpaceGenericGrayGamma2_2
-  SwiftName: CGColorSpace.genericGrayGamma2_2
-- Name: kCGColorSpaceGenericXYZ
-  SwiftName: CGColorSpace.genericXYZ
-- Name: kCGColorSpaceGenericLab
-  SwiftName: CGColorSpace.genericLab
-- Name: kCGColorSpaceACESCGLinear
-  SwiftName: CGColorSpace.acescgLinear
-- Name: kCGColorSpaceITUR_709
-  SwiftName: CGColorSpace.itur_709
-- Name: kCGColorSpaceITUR_2020
-  SwiftName: CGColorSpace.itur_2020
-- Name: kCGColorSpaceROMMRGB
-  SwiftName: CGColorSpace.rommrgb
-- Name: kCGColorSpaceDCIP3
-  SwiftName: CGColorSpace.dcip3
-- Name: kCGColorSpaceExtendedLinearITUR_2020
-  SwiftName: CGColorSpace.extendedLinearITUR_2020
-- Name: kCGColorSpaceExtendedLinearDisplayP3
-  SwiftName: CGColorSpace.extendedLinearDisplayP3
-- Name: kCGColorSpaceITUR_2020_PQ_EOTF
-  SwiftName: CGColorSpace.itur_2020_PQ_EOTF
-- Name: kCGColorSpaceITUR_2020_PQ
-  SwiftName: CGColorSpace.itur_2020_PQ
-- Name: kCGColorSpaceDisplayP3_PQ_EOTF
-  SwiftName: CGColorSpace.displayP3_PQ_EOTF
-- Name: kCGColorSpaceDisplayP3_PQ
-  SwiftName: CGColorSpace.displayP3_PQ
-- Name: kCGColorSpaceDisplayP3_HLG
-  SwiftName: CGColorSpace.displayP3_HLG
-- Name: kCGColorSpaceITUR_2020_HLG
-  SwiftName: CGColorSpace.itur_2020_HLG
-- Name: kCGColorSpaceExtendedSRGB
-  SwiftName: CGColorSpace.extendedSRGB
-- Name: kCGColorSpaceLinearSRGB
-  SwiftName: CGColorSpace.linearSRGB
-- Name: kCGColorSpaceExtendedLinearSRGB
-  SwiftName: CGColorSpace.extendedLinearSRGB
-- Name: kCGColorSpaceExtendedGray
-  SwiftName: CGColorSpace.extendedGray
-- Name: kCGColorSpaceLinearGray
-  SwiftName: CGColorSpace.linearGray
-- Name: kCGColorSpaceExtendedLinearGray
-  SwiftName: CGColorSpace.extendedLinearGray
-- Name: kCGFontVariationAxisName
-  SwiftName: CGFont.variationAxisName
-- Name: kCGFontVariationAxisMinValue
-  SwiftName: CGFont.variationAxisMinValue
-- Name: kCGFontVariationAxisMaxValue
-  SwiftName: CGFont.variationAxisMaxValue
-- Name: kCGFontVariationAxisDefaultValue
-  SwiftName: CGFont.variationAxisDefaultValue
-- Name: kCGColorConversionBlackPointCompensation
-  SwiftName: CGColor.conversionBlackPointCompensation
-- Name: kCGColorConversionTRCSize
-  SwiftName: CGColor.conversionTRCSize
-- Name: kCGPDFTagPropertyActualText
-  SwiftName: CGPDFTagProperty.actualText
-- Name: kCGPDFTagPropertyAlternativeText
-  SwiftName: CGPDFTagProperty.alternativeText
-- Name: kCGPDFTagPropertyTitleText
-  SwiftName: CGPDFTagProperty.titleText
-- Name: kCGPDFTagPropertyLanguageText
-  SwiftName: CGPDFTagProperty.languageText
-- Name: kCGDisplayStreamSourceRect
-  SwiftName: CGDisplayStream.sourceRect
-- Name: kCGDisplayStreamDestinationRect
-  SwiftName: CGDisplayStream.destinationRect
-- Name: kCGDisplayStreamPreserveAspectRatio
-  SwiftName: CGDisplayStream.preserveAspectRatio
-- Name: kCGDisplayStreamColorSpace
-  SwiftName: CGDisplayStream.colorSpace
-- Name: kCGDisplayStreamMinimumFrameTime
-  SwiftName: CGDisplayStream.minimumFrameTime
-- Name: kCGDisplayStreamShowCursor
-  SwiftName: CGDisplayStream.showCursor
-- Name: kCGDisplayStreamQueueDepth
-  SwiftName: CGDisplayStream.queueDepth
-- Name: kCGDisplayStreamYCbCrMatrix
-  SwiftName: CGDisplayStream.yCbCrMatrix
-- Name: kCGDisplayStreamYCbCrMatrix_ITU_R_709_2
-  SwiftName: CGDisplayStream.yCbCrMatrix_ITU_R_709_2
-- Name: kCGDisplayStreamYCbCrMatrix_ITU_R_601_4
-  SwiftName: CGDisplayStream.yCbCrMatrix_ITU_R_601_4
-- Name: kCGDisplayStreamYCbCrMatrix_SMPTE_240M_1995
-  SwiftName: CGDisplayStream.yCbCrMatrix_SMPTE_240M_1995
 
 #
 # Enums

```