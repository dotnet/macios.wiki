#AppKit.framework

https://github.com/xamarin/xamarin-macios/pull/7295

``` diff
diff -ruN /tmp/77432-23849/AppKit.framework/Headers/NSItemProvider.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h
--- /tmp/77432-23849/AppKit.framework/Headers/NSItemProvider.h	2019-08-27 14:45:21.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSItemProvider.h	2019-08-08 00:52:25.000000000 -0400
@@ -27,10 +27,10 @@
 @end
 
 // UTI subtypes for data detector types. They are sub-UTIs of com.apple.structured-text which conforms to public.plain-text
-APPKIT_EXTERN NSString * const NSTypeIdentifierDateText API_AVAILABLE(macos(10.10), ios(8.0)); // NSTextCheckingTypeDate, com.apple.structured-text.date
-APPKIT_EXTERN NSString * const NSTypeIdentifierAddressText API_AVAILABLE(macos(10.10), ios(8.0)); // NSTextCheckingTypeAddress, com.apple.structured-text.address
-APPKIT_EXTERN NSString * const NSTypeIdentifierPhoneNumberText API_AVAILABLE(macos(10.10), ios(8.0)); // NSTextCheckingTypePhoneNumber, com.apple.structured-text.telephone-number
-APPKIT_EXTERN NSString * const NSTypeIdentifierTransitInformationText API_AVAILABLE(macos(10.10), ios(8.0)); // NSTextCheckingTypeTransitInformation, com.apple.structured-text.transit-information
+APPKIT_EXTERN NSString * const NSTypeIdentifierDateText NS_AVAILABLE(10_10, 8_0); // NSTextCheckingTypeDate, com.apple.structured-text.date
+APPKIT_EXTERN NSString * const NSTypeIdentifierAddressText NS_AVAILABLE(10_10, 8_0); // NSTextCheckingTypeAddress, com.apple.structured-text.address
+APPKIT_EXTERN NSString * const NSTypeIdentifierPhoneNumberText NS_AVAILABLE(10_10, 8_0); // NSTextCheckingTypePhoneNumber, com.apple.structured-text.telephone-number
+APPKIT_EXTERN NSString * const NSTypeIdentifierTransitInformationText NS_AVAILABLE(10_10, 8_0); // NSTextCheckingTypeTransitInformation, com.apple.structured-text.transit-information
 
 API_UNAVAILABLE_END
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/77432-23849/AppKit.framework/Headers/NSTextContainer.h /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h
--- /tmp/77432-23849/AppKit.framework/Headers/NSTextContainer.h	2019-08-27 14:45:20.000000000 -0400
+++ /Applications/Xcode11-beta7.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSTextContainer.h	2019-08-08 00:52:17.000000000 -0400
@@ -58,7 +58,7 @@
 - (NSRect)lineFragmentRectForProposedRect:(NSRect)proposedRect atIndex:(NSUInteger)characterIndex writingDirection:(NSWritingDirection)baseWritingDirection remainingRect:(nullable NSRect *)remainingRect API_AVAILABLE(macos(10.11), ios(7.0), tvos(9.0));
 
 // Returns YES if the receiver is a rectangular shape defined simply by -size. TextKit utilizes this information for enabling various layout optimizations. NSLayoutManager disables non-contiguous layout when this property is NO. The default implementation returns NO when -exclusionPaths has 1 or more items, -maximumNumberOfLines is not 0, or -lineFragmentRectForProposedRect:atIndex:writingDirection:remainingRect: is overridden. It's recommended to override this property when -lineFragmentRectForProposedRect:atIndex:writingDirection:remainingRect: is overridden.
-@property (getter=isSimpleRectangularTextContainer, readonly) BOOL simpleRectangularTextContainer API_AVAILABLE(macos(10.0), ios(9.0));
+@property (getter=isSimpleRectangularTextContainer, readonly) BOOL simpleRectangularTextContainer NS_AVAILABLE(10_0, 9_0);
 
 
 /**************************** View synchronization ****************************/

```
