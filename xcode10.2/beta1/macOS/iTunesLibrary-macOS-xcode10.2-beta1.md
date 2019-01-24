#iTunesLibrary.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h	2018-09-15 06:40:45.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/iTunesLibrary.framework/Headers/ITLibMediaEntity.h	2019-01-16 06:47:24.000000000 -0500
@@ -1,6 +1,6 @@
 /*!
 	@file		ITLibMediaEntity.h
-	@copyright	© 2012-2016 Apple Inc.
+	@copyright	© 2012-2019 Apple Inc.
  */
 
 #import <Foundation/Foundation.h>
@@ -40,7 +40,7 @@
 	@param properties A set of keys for the properties that will be enumerated, or nil to enumerate all properties.
 	@param block A block object that executes for each property in the properties set.
  */
-- (void) enumerateValuesForProperties:(NSSet<NSString *> *) properties usingBlock: (void (^)(NSString *property, id value, BOOL *stop)) block;
+- (void) enumerateValuesForProperties:(NSSet<NSString *> * _Nullable) properties usingBlock: (void (^)(NSString *property, id value, BOOL *stop)) block;
 
 /*!
 	@abstract Executes a provided block with the fetched values for all properties in the entity except for the provided set.
@@ -52,7 +52,7 @@
 	@param properties A set of property keys that should NOT be enumerated, or nil to enumerate all properties.
 	@param block A block object that executes for each property except for the ones in the properties set.
  */
-- (void) enumerateValuesExceptForProperties:(NSSet<NSString *> *) properties usingBlock: (void (^)(NSString *property, id value, BOOL *stop)) block;
+- (void) enumerateValuesExceptForProperties:(NSSet<NSString *> * _Nullable) properties usingBlock: (void (^)(NSString *property, id value, BOOL *stop)) block;
 
 @end
 

```