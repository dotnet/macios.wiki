#TVServices.framework

``` diff
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h	2017-07-28 03:08:05.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentIdentifier.h	2017-08-15 01:41:42.000000000 -0400
@@ -13,7 +13,7 @@
 
 /*!
  @class         TVContentIdentifier
- @abstract		Represents unique identifiers for TVContentItems.
+ @abstract      Represents unique identifiers for TVContentItems.
  @discussion    A content identifier is represented by a string, with an optional
                 hierarchical structure of other content identifiers. A content identifier
                 should be unique to a particular Content Item, across ALL past, current,
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2017-07-28 03:08:05.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVContentItem.h	2017-08-15 01:13:33.000000000 -0400
@@ -18,8 +18,8 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
- @class			TVContentItem
- @abstract		An object describing a piece or group of content.
+ @class         TVContentItem
+ @abstract      An object describing a piece or group of content.
  @discussion    Most properties are optional, and indeed some properties
                 will not apply to all individual items or groups or types
                 of content.
@@ -55,7 +55,7 @@
     
     // Specify at most one user interface style.
     // If there is no URL for the trait describing the system's current state,
-    // the system will try the other one.
+    // the system will try the other one, then try with no traits (0).
     TVContentItemImageTraitUserInterfaceStyleLight = (1 << 8),
     TVContentItemImageTraitUserInterfaceStyleDark = (2 << 8),
 
@@ -95,7 +95,7 @@
  @property      imageShape
  @abstract      A TVContentItemImageShape value describing the intended aspect
                 ratio or shape of the image.
- @discussion	For Top Shelf purposes: the subset of values which are valid in
+ @discussion    For Top Shelf purposes: the subset of values which are valid in
                 in this property, for TVContentItems in the topShelfItems property
                 of the TVTopShelfProvider, depends on the value of the topShelfStyle
                 property of the TVTopShelfProvider:
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfProvider.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfProvider.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfProvider.h	2017-07-28 03:08:05.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/TVServices.framework/Headers/TVTopShelfProvider.h	2017-08-15 01:41:42.000000000 -0400
@@ -19,10 +19,10 @@
 } NS_AVAILABLE_IOS(9_0);
 
 /*!
- @protocol		TVTopShelfProvider
- @abstract		A protocol implemented by applications to provided items for
+ @protocol      TVTopShelfProvider
+ @abstract      A protocol implemented by applications to provided items for
                 display in the main menu's top shelf of an Apple TV.
- @discussion	This is a protocol which can be adopted by an app's TV Services
+ @discussion    This is a protocol which can be adopted by an app's TV Services
                 extension, on the principal class of the extension.
                 Apps which want to provide dynamic content to the top shelf,
                 rather than have the system use the static image submitted with
@@ -34,16 +34,16 @@
 @protocol TVTopShelfProvider
 
 /*!
- @property		topShelfStyle
- @abstract		The user interface style that should be used to display the
+ @property      topShelfStyle
+ @abstract      The user interface style that should be used to display the
                 content items.
  */
 @required
 @property (readonly) TVTopShelfContentStyle topShelfStyle;
 
 /*!
- @property		topShelfItems
- @abstract		An array of TVContentItems for display.
+ @property      topShelfItems
+ @abstract      An array of TVContentItems for display.
  @discussion    If the value is an empty array, the system may fall back to using
                 the containing application's static main menu top shelf image.
  */
@@ -53,8 +53,8 @@
 @end
 
 /*!
- @constant		TVTopShelfItemsDidChangeNotification
- @abstract		The name of a notification the extension or containing app can
+ @constant      TVTopShelfItemsDidChangeNotification
+ @abstract      The name of a notification the extension or containing app can
                 post to tell observers within the process, and the system, that
                 the Top Shelf data has changed.
  @discussion    Post the notification to the process-local NSNotificationCenter

```