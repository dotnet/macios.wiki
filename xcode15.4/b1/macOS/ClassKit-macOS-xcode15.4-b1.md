#ClassKit.framework

``` diff
diff -ruN /Applications/Xcode_15.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivityItem.h /Applications/Xcode_15.4.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivityItem.h
--- /Applications/Xcode_15.3.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivityItem.h	2024-02-10 05:05:12
+++ /Applications/Xcode_15.4.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivityItem.h	2024-04-07 22:26:36
@@ -2,7 +2,7 @@
 //  CLSActivityItem.h
 //  ClassKit
 //
-//  Copyright © 2018-2023 Apple Inc. All rights reserved.
+//  Copyright © 2018-2024 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -18,7 +18,7 @@
 @interface CLSActivityItem : CLSObject
 
 /*!
- @abstract      Title of what this ActivityItem respresents.
+ @abstract      Title of what this ActivityItem represents.
  @discussion    This will be the title associated with the activity item in the generated progress report.
  */
 @property (nonatomic, copy) NSString *title;

```