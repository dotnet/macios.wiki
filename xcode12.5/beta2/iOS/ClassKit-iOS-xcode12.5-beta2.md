#ClassKit.framework

``` diff
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h	2021-01-28 15:14:22.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ClassKit.framework/Headers/CLSContext.h	2021-02-15 03:55:51.000000000 -0500
@@ -236,19 +236,19 @@
  @abstract      Child contexts that can be navigated to from this context.
  @discussion    Returns all the child contexts added via @code -[CLSContext addNavigationChildContext:] @endcode
 */
-@property (nonatomic, copy, readonly) NSArray<CLSContext *> *navigationChildContexts API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.0)) API_UNAVAILABLE(watchos, tvos);
+@property (nonatomic, copy, readonly) NSArray<CLSContext *> *navigationChildContexts API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.5)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  @abstract      Adds a child context to specify the user can navigate to the child from this context.
  @discussion    Used only for presentation purpose. Unlike @code -[CLSContext addChildContext:] @endcode, this method does not affect the identifierPath.
 */
-- (void)addNavigationChildContext:(CLSContext *)child API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)addNavigationChildContext:(CLSContext *)child API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.5)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  @abstract      Removes the navigation path to the child context from this context.
  @discussion    Used only for presentation purpose. Unlike @code -[CLSContext removeFromParent:] @endcode, this method does not affect the identiferPath.
 */
-- (void)removeNavigationChildContext:(CLSContext *)child API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)removeNavigationChildContext:(CLSContext *)child API_AVAILABLE(ios(14.5), macos(11.3), macCatalyst(14.5)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 

```