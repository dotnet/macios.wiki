#TVServices.framework
https://github.com/xamarin/xamarin-macios/pull/10184

``` diff
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/NSUserActivity+TVServices.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/NSUserActivity+TVServices.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/NSUserActivity+TVServices.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/NSUserActivity+TVServices.h	2020-11-10 17:12:44.000000000 -0500
@@ -0,0 +1,16 @@
+//
+//  NSUserActivity+TVServices.h
+//  TVServices Framework
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <TVServices/TVServicesDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// The activity type used to continue browsing a TV channel programming guide.
+TV_EXTERN NSString * const TVUserActivityTypeBrowsingChannelGuide API_AVAILABLE(tvos(14.3));
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.h	2020-09-29 16:14:50.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVServices.h	2020-11-10 17:09:18.000000000 -0500
@@ -27,3 +27,5 @@
 #import <TVServices/TVTopShelfObject.h>
 #import <TVServices/TVTopShelfSectionedItem.h>
 #import <TVServices/TVTopShelfSectionedContent.h>
+
+#import <TVServices/NSUserActivity+TVServices.h>

```