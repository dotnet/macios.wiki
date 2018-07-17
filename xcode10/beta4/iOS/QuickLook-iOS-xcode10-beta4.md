#QuickLook.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailProvider.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailProvider.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailProvider.h	2018-06-29 16:30:53.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailProvider.h	2018-07-12 11:48:49.000000000 +0200
@@ -5,6 +5,10 @@
 //  Copyright 2016 Apple Inc. All rights reserved.
 //
 
+#if !defined(USE_PUBLIC_QUICKLOOK_HEADERS) && __has_include(<QuickLookSupport/QLThumbnailProvider.h>)
+#import <QuickLookSupport/QLThumbnailProvider.h>
+#else
+
 #import <Foundation/Foundation.h>
 #import <QuickLook/QLBase.h>
 
@@ -29,3 +33,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailReply.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailReply.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailReply.h	2018-06-29 16:30:53.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailReply.h	2018-07-12 11:48:49.000000000 +0200
@@ -5,6 +5,10 @@
 //  Copyright 2016 Apple Inc. All rights reserved.
 //
 
+#if !defined(USE_PUBLIC_QUICKLOOK_HEADERS) && __has_include(<QuickLookSupport/QLThumbnailReply.h>)
+#import <QuickLookSupport/QLThumbnailReply.h>
+#else
+
 #import <CoreGraphics/CoreGraphics.h>
 #import <Foundation/Foundation.h>
 #import <QuickLook/QLBase.h>
@@ -59,3 +63,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h	2018-06-29 16:30:53.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuickLook.framework/Headers/QLThumbnailRequest.h	2018-07-12 11:48:49.000000000 +0200
@@ -5,6 +5,10 @@
 //  Copyright 2016 Apple Inc. All rights reserved.
 //
 
+#if !defined(USE_PUBLIC_QUICKLOOK_HEADERS) && __has_include(<QuickLookSupport/QLThumbnailProvider.h>)
+#import <QuickLookSupport/QLThumbnailRequest.h>
+#else
+
 #import <CoreGraphics/CoreGraphics.h>
 #import <Foundation/Foundation.h>
 #import <QuickLook/QLBase.h>
@@ -25,3 +29,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif

```