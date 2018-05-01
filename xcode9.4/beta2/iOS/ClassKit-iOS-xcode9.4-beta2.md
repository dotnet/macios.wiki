#ClassKit.framework
## Vincent

``` diff
diff -ruN /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivity.h /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivity.h
--- /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivity.h	2018-03-26 01:03:57.000000000 -0400
+++ /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivity.h	2018-04-22 08:51:55.000000000 -0400
@@ -28,19 +28,19 @@
  @abstract      Current progress as a decimal representation of a percentage.
  @discussion    Should be [0.0, 1.0].
  */
-@property (nonatomic) double progress;
+@property (nonatomic, assign) double progress;
 
 /*!
  @abstract      Returns the total time tracked in this activity (excluding any previous activities).
  @discussion    The time between calling @c -start and @c -stop.
  */
-@property (nonatomic, readonly) NSTimeInterval duration;
+@property (nonatomic, assign, readonly) NSTimeInterval duration;
 
 /*!
  @abstract      The primary activityItem to be reported on.
  @discussion    This can be nil indicating @c progress property is the primary data instead of any activityItems.
  */
-@property (nullable, nonatomic) __kindof CLSActivityItem *primaryActivityItem;
+@property (nullable, nonatomic, strong) __kindof CLSActivityItem *primaryActivityItem;
 
 /*!
  @abstract      Adds progress to this activity.
@@ -59,7 +59,7 @@
 /*!
  @abstract      Array of all additional activity items on this CLSActivity.
  */
-@property (nonatomic, readonly) NSArray<__kindof CLSActivityItem *> *additionalActivityItems;
+@property (nonatomic, strong, readonly) NSArray<__kindof CLSActivityItem *> *additionalActivityItems;
 
 @end
 
@@ -69,7 +69,7 @@
 /*!
  @abstract      Returns whether this Activity has been started or not.
  */
-@property (nonatomic, readonly, getter=isStarted) BOOL started;
+@property (nonatomic, assign, readonly, getter=isStarted) BOOL started;
 
 /*!
  @abstract      Start Activity.
@@ -92,7 +92,7 @@
  @abstract      Returns the current activity.
  @discussion    Activity associated with a context.  If no activity was ever created this is nil. See: @c -[CLSContext createNewActivity]; for more details.
  */
-@property (nullable, nonatomic, readonly) CLSActivity *currentActivity;
+@property (nullable, nonatomic, strong, readonly) CLSActivity *currentActivity;
 
 /*!
  @abstract      Creates a new activity
diff -ruN /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivityItem.h /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivityItem.h
--- /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivityItem.h	2018-03-26 01:03:57.000000000 -0400
+++ /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSActivityItem.h	2018-04-22 08:51:55.000000000 -0400
@@ -26,7 +26,7 @@
  @abstract      An identifier that is unique within its owning activity
  @discussion    The identifier can be used to look up existing activityItems in a given activity.
  */
-@property (nonatomic, readonly) NSString *identifier;
+@property (nonatomic, copy, readonly) NSString *identifier;
 
 - (instancetype)init NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSBinaryItem.h /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSBinaryItem.h
--- /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSBinaryItem.h	2018-03-26 01:03:57.000000000 -0400
+++ /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSBinaryItem.h	2018-04-22 08:51:55.000000000 -0400
@@ -25,13 +25,13 @@
 /*!
  @abstract      True or false value.
  */
-@property (nonatomic) BOOL value;
+@property (nonatomic, assign) BOOL value;
 
 /*!
  @abstract      Value type of this CLSBinaryItem.
  @discussion    The type that best describes this CLSBinaryItem value.
  */
-@property (nonatomic, readonly) CLSBinaryValueType valueType;
+@property (nonatomic, assign, readonly) CLSBinaryValueType valueType;
 
 /*!
  @abstract      Create an item that represents a binary value
diff -ruN /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h
--- /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h	2018-03-26 00:48:16.000000000 -0400
+++ /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h	2018-04-22 08:51:55.000000000 -0400
@@ -64,20 +64,20 @@
  @abstract      App-assigned identifier. This identifier should work across users and devices and be unique with regards to its siblings within its parent.
  @discussion    The identifier could be used to embed information later used for deep linking. For example: @em hydrogen-element, or @em chapter-1.
  */
-@property (nonatomic, readonly) NSString *identifier;
+@property (nonatomic, copy, readonly) NSString *identifier;
 
 
 /*!
  @abstract      Alternative deep link URL using universal links.
  @discussion    If your app supports universal links, you can supply them here to link the content this context represents.
  */
-@property (nullable, nonatomic) NSURL *universalLinkURL API_AVAILABLE(ios(11.4)) API_UNAVAILABLE(macos, watchos, tvos);
+@property (nullable, nonatomic, strong) NSURL *universalLinkURL API_AVAILABLE(ios(11.4)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  @abstract      Type of this context
  @discussion    The type that best describes this context.
  */
-@property (nonatomic, readonly) CLSContextType type;
+@property (nonatomic, assign, readonly) CLSContextType type;
 
 /*!
  @abstract      Title of this context.
@@ -111,7 +111,7 @@
 /*!
  @discussion    Returns true if self is the active context.
  */
-@property (nonatomic, getter=isActive) BOOL active;
+@property (nonatomic, assign, readonly, getter=isActive) BOOL active;
 
 /*!
  @abstract      Marks contexts as active.
@@ -132,10 +132,10 @@
 /*!
  @abstract      Returns the parent of this context.
  */
-@property (nullable, nonatomic, readonly) CLSContext *parent;
+@property (nullable, nonatomic, weak, readonly) CLSContext *parent;
 
 /*!
- @abstract      Removes this child contexts from its parent.
+ @abstract      Removes this child context from its parent.
  @discussion    If you remove a context from its parent and do not add it as a child of another
                 context, it will be deleted when you call -save on the dataStore.
  */
diff -ruN /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDataStore.h /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDataStore.h
--- /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDataStore.h	2018-03-26 00:48:16.000000000 -0400
+++ /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSDataStore.h	2018-04-22 08:51:55.000000000 -0400
@@ -45,23 +45,23 @@
  @abstract      The data store provides read/write access to your app's ClassKit data.
  @discussion    Data written to the data store is automatically synced via iCloud across the user's devices.
  */
-@property (class, nonatomic, readonly) CLSDataStore *shared;
+@property (class, nonatomic, strong, readonly) CLSDataStore *shared;
 
 /*!
  @abstract      Fetch the top level context for the current app.
  @discussion    The main context is automatically created. Add child contexts to this context to persist them in the data store.
  */
-@property (nonatomic, readonly) CLSContext *mainAppContext;
+@property (nonatomic, strong, readonly) CLSContext *mainAppContext;
 
 /*!
  @abstract      Returns the context that is currently active. If no context is active, this will return nil.
  */
-@property (nullable, nonatomic, readonly) CLSContext *activeContext;
+@property (nullable, nonatomic, strong, readonly) CLSContext *activeContext;
 
 /*!
- @abstract      Returns the activity that is currently running.
+ @abstract      Returns the most recently started activity that is running.
  */
-@property (nullable, nonatomic, readonly) CLSActivity *runningActivity;
+@property (nullable, nonatomic, strong, readonly) CLSActivity *runningActivity;
 
 /*!
  @abstract      The data store delegate allows for easy population of the app's context hierarchy.
diff -ruN /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSObject.h /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSObject.h
--- /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSObject.h	2018-03-26 01:03:57.000000000 -0400
+++ /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSObject.h	2018-04-22 08:51:55.000000000 -0400
@@ -20,17 +20,15 @@
 /*!
  @abstract      The date this object was created.
  */
-@property (nonatomic, readonly) NSDate *dateCreated;
+@property (nonatomic, strong, readonly) NSDate *dateCreated;
 
 /*!
  @abstract      The date this object was last modified.
  */
-@property (nonatomic, readonly) NSDate *dateLastModified;
+@property (nonatomic, strong, readonly) NSDate *dateLastModified;
 
 - (instancetype)init NS_UNAVAILABLE;
 
-- (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSQuantityItem.h /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSQuantityItem.h
--- /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSQuantityItem.h	2018-03-26 01:03:57.000000000 -0400
+++ /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSQuantityItem.h	2018-04-22 08:51:55.000000000 -0400
@@ -19,7 +19,7 @@
 /*!
  @abstract      Quantity awarded.
  */
-@property (nonatomic) double quantity;
+@property (nonatomic, assign) double quantity;
 
 /*!
  @abstract      Create a quantity item with an identifier and title.
diff -ruN /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSScoreItem.h /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSScoreItem.h
--- /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSScoreItem.h	2018-03-26 01:03:57.000000000 -0400
+++ /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSScoreItem.h	2018-04-22 08:51:55.000000000 -0400
@@ -20,13 +20,13 @@
  @abstract      Score out of @c maxScore.
  @discussion    Should be between zero and @c maxScore [0.0,maxScore].
  */
-@property (nonatomic) double score;
+@property (nonatomic, assign) double score;
 
 /*!
  @abstract      Total score possible.
  @discussion    Must be greater than zero.
  */
-@property (nonatomic) double maxScore;
+@property (nonatomic, assign) double maxScore;
 
 /*!
  @abstract      Create a score item with identifiers, title, score and maximum score.
diff -ruN /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/NSUserActivity+CLSDeepLinks.h /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/NSUserActivity+CLSDeepLinks.h
--- /Applications/Xcode94-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/NSUserActivity+CLSDeepLinks.h	2018-03-26 01:03:57.000000000 -0400
+++ /Applications/Xcode94-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/NSUserActivity+CLSDeepLinks.h	2018-04-22 08:51:55.000000000 -0400
@@ -15,14 +15,14 @@
 /*!
  @abstract      Returns whether the user activity is a ClassKit deep link.
  */
-@property (nonatomic, readonly) BOOL isClassKitDeepLink API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos);
+@property (nonatomic, assign, readonly) BOOL isClassKitDeepLink API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /*!
  @abstract      Returns the context identifier path you should deep link to.
  @discussion    For example for the context identifier path @c @["swift-programming-book", @c "chapter1"],
                 your app should direct the user to @em chapter1 in @em swift-programming-book.
  */
-@property (nonatomic, readonly, nullable) NSArray<NSString *> *contextIdentifierPath API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos);
+@property (nullable, nonatomic, strong, readonly) NSArray<NSString *> *contextIdentifierPath API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 

```