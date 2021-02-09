# ClassKit.framework
https://github.com/xamarin/xamarin-macios/pull/10595

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivity.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivity.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivity.h	2021-01-08 12:25:51.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivity.h	2021-01-28 15:14:22.000000000 -0500
@@ -2,9 +2,10 @@
 //  CLSActivity.h
 //  ClassKit
 //
-//  Copyright © 2018 - 2019 Apple Inc. All rights reserved.
+//  Copyright © 2018-2020 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 #import <ClassKit/CLSObject.h>
 #import <ClassKit/CLSContext.h>
 #import <ClassKit/CLSActivityItem.h>
@@ -83,6 +84,12 @@
  */
 - (void)stop;
 
+/*!
+@abstract Deletes all activity items.
+@discussion Convenience method to delete all activity items associated with the current activity.
+*/
+- (void)removeAllActivityItems API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.5)) API_UNAVAILABLE(watchos, tvos);
+
 @end
 
 API_AVAILABLE(ios(11.3), macos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos, tvos)
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h	2021-01-08 12:25:51.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h	2021-01-28 15:14:22.000000000 -0500
@@ -2,13 +2,14 @@
 //  CLSContext.h
 //  ClassKit
 //
-//  Copyright © 2016 - 2020 Apple Inc. All rights reserved.
+//  Copyright © 2016-2020 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CGImage.h>
 #import <ClassKit/CLSDefines.h>
 #import <ClassKit/CLSObject.h>
 #import <ClassKit/CLSProgressReportingCapability.h>
-#import <CoreGraphics/CGImage.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -231,6 +232,24 @@
 - (void)descendantMatchingIdentifierPath:(NSArray<NSString *> *)identifierPath
                               completion:(void(^)(CLSContext * _Nullable context, NSError * _Nullable error))completion;
 
+/*!
+ @abstract      Child contexts that can be navigated to from this context.
+ @discussion    Returns all the child contexts added via @code -[CLSContext addNavigationChildContext:] @endcode
+*/
+@property (nonatomic, copy, readonly) NSArray<CLSContext *> *navigationChildContexts API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.0)) API_UNAVAILABLE(watchos, tvos);
+
+/*!
+ @abstract      Adds a child context to specify the user can navigate to the child from this context.
+ @discussion    Used only for presentation purpose. Unlike @code -[CLSContext addChildContext:] @endcode, this method does not affect the identifierPath.
+*/
+- (void)addNavigationChildContext:(CLSContext *)child API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.0)) API_UNAVAILABLE(watchos, tvos);
+
+/*!
+ @abstract      Removes the navigation path to the child context from this context.
+ @discussion    Used only for presentation purpose. Unlike @code -[CLSContext removeFromParent:] @endcode, this method does not affect the identiferPath.
+*/
+- (void)removeNavigationChildContext:(CLSContext *)child API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.0)) API_UNAVAILABLE(watchos, tvos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDataStore.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDataStore.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDataStore.h	2021-01-08 12:23:48.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDataStore.h	2021-01-28 15:10:44.000000000 -0500
@@ -2,9 +2,10 @@
 //  CLSDataStore.h
 //  ClassKit
 //
-//  Copyright © 2018 - 2019 Apple Inc. All rights reserved.
+//  Copyright © 2018-2020 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 #import <ClassKit/CLSDefines.h>
 #import <ClassKit/CLSContext.h>
 #import <ClassKit/CLSActivity.h>
@@ -113,6 +114,14 @@
  */
 - (void)removeContext:(CLSContext *)context;
 
+/*!
+@abstract Implement to fetch the current CLSActivity instance for your document to add progress to.
+@discussion Gets the currently CLSActivity for the file. If no current activity exists, one will be created for you.
+@param  url File url for the document.
+
+*/
+- (void)fetchActivityForURL:(NSURL *)url
+                 completion:(void(^)(CLSActivity * _Nullable activity, NSError * _Nullable error))completion API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.5)) API_UNAVAILABLE(watchos, tvos);
 @end
 
 NS_ASSUME_NONNULL_END

```