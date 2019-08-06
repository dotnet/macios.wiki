#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6717

``` diff
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/NSLayoutConstraint.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h
--- /tmp/22092-5719/UIKit.framework/Headers/NSLayoutConstraint.h	2019-07-29 14:47:41.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutConstraint.h	2019-07-25 17:56:58.000000000 -0400
@@ -17,6 +17,9 @@
 typedef float UILayoutPriority NS_TYPED_EXTENSIBLE_ENUM;
 static const UILayoutPriority UILayoutPriorityRequired API_AVAILABLE(ios(6.0)) = 1000; // A required constraint.  Do not exceed this.
 static const UILayoutPriority UILayoutPriorityDefaultHigh API_AVAILABLE(ios(6.0)) = 750; // This is the priority level with which a button resists compressing its content.
+static const UILayoutPriority UILayoutPriorityDragThatCanResizeScene API_AVAILABLE(macCatalyst(13.0)) = 510; // This is the appropriate priority level for a drag that may end up resizing the window's scene.
+static const UILayoutPriority UILayoutPrioritySceneSizeStayPut API_AVAILABLE(macCatalyst(13.0)) = 500; // This is the priority level at which the window's scene prefers to stay the same size.  It's generally not appropriate to make a constraint at exactly this priority. You want to be higher or lower.
+static const UILayoutPriority UILayoutPriorityDragThatCannotResizeScene API_AVAILABLE(macCatalyst(13.0)) = 490; // This is the priority level at which a split view divider, say, is dragged.  It won't resize the window's scene.
 static const UILayoutPriority UILayoutPriorityDefaultLow API_AVAILABLE(ios(6.0)) = 250; // This is the priority level at which a button hugs its contents horizontally.
 static const UILayoutPriority UILayoutPriorityFittingSizeLevel API_AVAILABLE(ios(6.0)) = 50; // When you send -[UIView systemLayoutSizeFittingSize:], the size fitting most closely to the target size (the argument) is computed.  UILayoutPriorityFittingSizeLevel is the priority level with which the view wants to conform to the target size in that computation.  It's quite low.  It is generally not appropriate to make a constraint at exactly this priority.  You want to be higher or lower.
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/NSLayoutManager.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h
--- /tmp/22092-5719/UIKit.framework/Headers/NSLayoutManager.h	2019-07-29 14:47:40.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSLayoutManager.h	2019-07-25 17:47:39.000000000 -0400
@@ -366,10 +366,10 @@
 - (CGGlyph)glyphAtIndex:(NSUInteger)glyphIndex; // Use -CGGlyphAtIndex: instead
 
 // 0.0 - 1.0.  Whenever (width of the real contents of the line) / (the line fragment width) is below this value, hyphenation will be attempted when laying out the line.  By default, the value is 0.0, meaning hyphenation is off.  A value of 1.0 causes hyphenation to be attempted always.  Note that hyphenation will slow down text layout and increase memory usage, so it should be used sparingly.  Maybe overridden on a per-paragraph basis by the NSParagraphStyle's hyphenationFactor.
-@property CGFloat hyphenationFactor API_DEPRECATED("Please use usesDefaultHyphenation or -[NSParagraphStyle hyphenationFactor] instead.", macos(10.0,10.15), ios(7.0,13.0), watchos(2.0,6.0), tvos(9.0,13.0)) API_UNAVAILABLE(uikitformac);
+@property CGFloat hyphenationFactor API_DEPRECATED("Please use usesDefaultHyphenation or -[NSParagraphStyle hyphenationFactor] instead.", macos(10.0,10.15), ios(7.0,13.0), watchos(2.0,6.0), tvos(9.0,13.0)) API_UNAVAILABLE(macCatalyst);
 
 // This is the glyph rendering primitive method.  Renders glyphs at positions into the graphicsContext.  The positions are in the user space coordinate system.  graphicsContext that passed in is already configured according to the text attributes arguments: font, textMatrix, and attributes.  The font argument represents the font applied to the graphics state.  The value can be different from the NSFontAttributeName value in the attributes argument because of various font substitutions that the system automatically executes.  The textMatrix is the affine transform mapping the text space coordinate system to the user space coordinate system.  The tx and ty components of textMatrix are ignored since Quartz overrides them with the glyph positions.
-- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const CGPoint *)positions count:(NSUInteger)glyphCount font:(UIFont *)font matrix:(CGAffineTransform)textMatrix attributes:(NSDictionary<NSAttributedStringKey, id> *)attributes inContext:(CGContextRef)graphicsContext API_DEPRECATED_WITH_REPLACEMENT("showCGGlyphs:positions:count:font:textMatrix:attributes:inContext:", macos(10.7,10.15), ios(7.0,13.0), watchos(2.0,6.0), tvos(9.0,13.0)) API_UNAVAILABLE(uikitformac);
+- (void)showCGGlyphs:(const CGGlyph *)glyphs positions:(const CGPoint *)positions count:(NSUInteger)glyphCount font:(UIFont *)font matrix:(CGAffineTransform)textMatrix attributes:(NSDictionary<NSAttributedStringKey, id> *)attributes inContext:(CGContextRef)graphicsContext API_DEPRECATED_WITH_REPLACEMENT("showCGGlyphs:positions:count:font:textMatrix:attributes:inContext:", macos(10.7,10.15), ios(7.0,13.0), watchos(2.0,6.0), tvos(9.0,13.0)) API_UNAVAILABLE(macCatalyst);
 
 @end
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h
--- /tmp/22092-5719/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-07-29 14:47:41.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSToolbar+UIKitAdditions.h	2019-07-25 17:56:58.000000000 -0400
@@ -8,7 +8,7 @@
 
 #import <TargetConditionals.h>
 
-#if TARGET_OS_UIKITFORMAC
+#if TARGET_OS_MACCATALYST
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIWindowScene.h>
@@ -21,13 +21,13 @@
 typedef NS_ENUM(NSInteger, UITitlebarTitleVisibility) {
     UITitlebarTitleVisibilityVisible,   // The title will be visible on top of the toolbar if there is one
     UITitlebarTitleVisibilityHidden     // No title will be visible. Window chrome will only appear if there is a toolbar
-} API_AVAILABLE(uikitformac(13.0));
+} API_AVAILABLE(macCatalyst(13.0));
 
 @interface UIWindowScene (NSToolbarAdditions)
-@property (nonatomic, readonly, nullable) UITitlebar *titlebar API_AVAILABLE(uikitformac(13.0));
+@property (nonatomic, readonly, nullable) UITitlebar *titlebar API_AVAILABLE(macCatalyst(13.0));
 @end
 
-API_AVAILABLE(uikitformac(13.0))
+API_AVAILABLE(macCatalyst(13.0))
 @interface UITitlebar : NSObject
 
 /*
@@ -47,6 +47,12 @@
  */
 @property (nonatomic) BOOL autoHidesToolbarInFullScreen;
 
+/*
+ If representedURL is not nil and its path is not empty, the window will show a document icon in the titlebar.
+ If the url represents a filename or other resource with a known icon, that icon will be used as the document icon.  Otherwise the default document icon will be used. If url is not nil and its path is not empty, the window will have a pop-up menu which can be shown via command-click on the area containing the document icon and title.  By default, this menu will display the path components of the url. If the url is nil or has an empty path, the window will not show a document icon and will not have a pop-up menu available via command-click.
+ */
+@property (nonatomic, nullable, copy) NSURL *representedURL;
+
 @end
 
 @interface NSToolbarItem (NSToolbarAdditions)
@@ -56,7 +62,7 @@
  The NSToolbarItem will be populated with the -title and/or -image from the UIBarButtonItem.
  UIBarButtonItems with a UIBarButtonSystemItem will be appropriately configured as well.
  */
-+ (instancetype)itemWithItemIdentifier:(NSToolbarItemIdentifier)itemIdentifier barButtonItem:(UIBarButtonItem *)barButtonItem API_AVAILABLE(uikitformac(13.0));
++ (instancetype)itemWithItemIdentifier:(NSToolbarItemIdentifier)itemIdentifier barButtonItem:(UIBarButtonItem *)barButtonItem API_AVAILABLE(macCatalyst(13.0));
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h
--- /tmp/22092-5719/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h	2019-07-29 14:47:40.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/NSTouchBar+UIKitAdditions.h	2019-07-25 17:56:58.000000000 -0400
@@ -8,7 +8,7 @@
 
 #import <TargetConditionals.h>
 
-#if TARGET_OS_UIKITFORMAC
+#if TARGET_OS_MACCATALYST
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKitDefines.h>
@@ -24,11 +24,11 @@
 /*
  The NSTouchBar object associated with this responder. If no NSTouchBar is explicitly set, UIResponder will send -makeTouchBar to itself to create the default NSTouchBar for this responder.
  */
-@property (nonatomic, strong, readwrite, nullable) NSTouchBar *touchBar API_AVAILABLE(uikitformac(13.0));
+@property (nonatomic, strong, readwrite, nullable) NSTouchBar *touchBar API_AVAILABLE(macCatalyst(13.0));
 /*
  Subclasses should override this method to create and configure the default NSTouchBar for this responder.
  */
-- (nullable NSTouchBar *)makeTouchBar API_AVAILABLE(uikitformac(13.0));
+- (nullable NSTouchBar *)makeTouchBar API_AVAILABLE(macCatalyst(13.0));
 @end
 
 @interface UIViewController (NSTouchBarProvider)
@@ -36,11 +36,11 @@
  Override to return a child view controller or nil. If non-nil, that view controller's touchBar will be used. If nil, self is used.
  Defaults to nil.
  */
-@property (nonatomic, readonly, nullable) UIViewController *childViewControllerForTouchBar API_AVAILABLE(uikitformac(13.0));
+@property (nonatomic, readonly, nullable) UIViewController *childViewControllerForTouchBar API_AVAILABLE(macCatalyst(13.0));
 /*
  Whenever the return value from -childViewControllerForTouchBar changes, -setNeedsTouchBarUpdate should be called.
  */
-- (void)setNeedsTouchBarUpdate API_AVAILABLE(uikitformac(13.0));
+- (void)setNeedsTouchBarUpdate API_AVAILABLE(macCatalyst(13.0));
 
 @end
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIActivityItemsConfiguration.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemsConfiguration.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIActivityItemsConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemsConfiguration.h	2019-07-25 17:52:53.000000000 -0400
@@ -0,0 +1,47 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIActivityItemsConfiguration.h>)
+//
+//  UIActivityItemsConfiguration.h
+//  UIKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <UIKit/UIActivityItemsConfigurationReading.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIActivity;
+@class UIViewController;
+@class UIView;
+
+
+// A configuration that allows a responder to export data through a variety of interactions.
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos)
+@interface UIActivityItemsConfiguration : NSObject <UIActivityItemsConfigurationReading>
+
+@property (nonatomic, strong, nullable) id localObject; // A local object retained for the convenience of the app developer
+@property (nonatomic, copy) NSArray<UIActivityItemsConfigurationInteraction> *supportedInteractions; // Defaults to all known interactions
+@property (nonatomic, strong, nullable) id _Nullable (^metadataProvider)(UIActivityItemsConfigurationMetadataKey key);
+@property (nonatomic, strong, nullable) id _Nullable (^perItemMetadataProvider)(NSInteger index, UIActivityItemsConfigurationMetadataKey key);
+@property (nonatomic, strong, nullable) NSItemProvider *_Nullable (^previewProvider)(NSInteger index, UIActivityItemsConfigurationPreviewIntent intent, CGSize suggestedSize);
+@property (nonatomic, strong, nullable) NSArray<UIActivity *> *(^applicationActivitiesProvider)(void);
+
++ (instancetype)activityItemsConfigurationWithObjects:(NSArray<id<NSItemProviderWriting> > *)objects; // Provide data up front
++ (instancetype)activityItemsConfigurationWithItemProviders:(NSArray<NSItemProvider *> *)itemProviders; // Provide promised items
+
+- (instancetype)initWithObjects:(NSArray<id<NSItemProviderWriting> > *)objects NS_DESIGNATED_INITIALIZER; // Provide data up front
+- (instancetype)initWithItemProviders:(NSArray<NSItemProvider *> *)itemProviders NS_DESIGNATED_INITIALIZER; // Provide promised items
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIActivityItemsConfiguration.h>
+#endif
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIActivityItemsConfigurationReading.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemsConfigurationReading.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIActivityItemsConfigurationReading.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIActivityItemsConfigurationReading.h	2019-07-25 17:52:55.000000000 -0400
@@ -0,0 +1,57 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIActivityItemsConfigurationReading.h>)
+//
+//  UIActivityItemsConfigurationReading.h
+//  UIKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKitDefines.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class UIActivity;
+
+typedef NSString * UIActivityItemsConfigurationMetadataKey NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos);
+
+UIKIT_EXTERN UIActivityItemsConfigurationMetadataKey const UIActivityItemsConfigurationMetadataKeyTitle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos); // NSString or NSAttributedString - title
+UIKIT_EXTERN UIActivityItemsConfigurationMetadataKey const UIActivityItemsConfigurationMetadataKeyMessageBody API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos); // NSString or NSAttributedString - message body
+
+
+typedef NSString * UIActivityItemsConfigurationPreviewIntent NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos);
+
+UIKIT_EXTERN UIActivityItemsConfigurationPreviewIntent const UIActivityItemsConfigurationPreviewIntentFullSize API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos); // Full size preview image
+UIKIT_EXTERN UIActivityItemsConfigurationPreviewIntent const UIActivityItemsConfigurationPreviewIntentThumbnail API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos); // Thumbnail preview image
+
+
+typedef NSString * UIActivityItemsConfigurationInteraction NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos);
+
+UIKIT_EXTERN UIActivityItemsConfigurationInteraction const UIActivityItemsConfigurationInteractionShare API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos);
+
+
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos)
+@protocol UIActivityItemsConfigurationReading <NSObject>
+
+@property (nonatomic, readonly, copy) NSArray<NSItemProvider *> *itemProvidersForActivityItemsConfiguration;
+
+@optional
+
+- (BOOL)activityItemsConfigurationSupportsInteraction:(UIActivityItemsConfigurationInteraction)interaction NS_SWIFT_NAME(activityItemsConfigurationSupports(interaction:)); // If not implemented, defaults to YES.
+
+- (nullable id)activityItemsConfigurationMetadataForKey:(UIActivityItemsConfigurationMetadataKey)key NS_SWIFT_NAME(activityItemsConfigurationMetadata(key:));
+
+- (nullable id)activityItemsConfigurationMetadataForItemAtIndex:(NSInteger)index key:(UIActivityItemsConfigurationMetadataKey)key;
+
+- (nullable NSItemProvider *)activityItemsConfigurationPreviewForItemAtIndex:(NSInteger)index intent:(UIActivityItemsConfigurationPreviewIntent)intent suggestedSize:(CGSize)suggestedSize;
+
+@property (nonatomic, readonly, nullable, copy) NSArray <UIActivity *> *applicationActivitiesForActivityItemsConfiguration;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIActivityItemsConfigurationReading.h>
+#endif
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIBarAppearance.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarAppearance.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIBarAppearance.h	2019-07-29 14:47:40.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarAppearance.h	2019-07-25 17:53:00.000000000 -0400
@@ -31,6 +31,8 @@
 
 - (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
+- (instancetype)copy;
+
 /// Reset background and shadow properties to their defaults.
 - (void)configureWithDefaultBackground;
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIBarButtonItem.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIBarButtonItem.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItem.h	2019-07-25 17:46:37.000000000 -0400
@@ -47,7 +47,8 @@
     UIBarButtonSystemItemFastForward,
     UIBarButtonSystemItemUndo API_AVAILABLE(ios(3.0)),
     UIBarButtonSystemItemRedo API_AVAILABLE(ios(3.0)),
-    UIBarButtonSystemItemPageCurl NS_ENUM_DEPRECATED_IOS(4_0, 11_0)
+    UIBarButtonSystemItemPageCurl NS_ENUM_DEPRECATED_IOS(4_0, 11_0),
+    UIBarButtonSystemItemClose API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos)
 };
 
 @class UIImage, UIView;
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIBarButtonItemAppearance.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItemAppearance.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIBarButtonItemAppearance.h	2019-07-29 14:47:40.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIBarButtonItemAppearance.h	2019-07-25 17:52:54.000000000 -0400
@@ -43,6 +43,8 @@
 
 - (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
+- (instancetype)copy;
+
 /// Reset this appearance to that of a given style.
 - (void)configureWithDefaultForStyle:(UIBarButtonItemStyle)style;
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIButton.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIButton.h	2019-07-29 14:47:41.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIButton.h	2019-07-25 17:52:51.000000000 -0400
@@ -28,6 +28,8 @@
     
     UIButtonTypePlain API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios, watchos), // standard system button without the blurred background view
     
+    UIButtonTypeClose API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos),
+    
     UIButtonTypeRoundedRect = UIButtonTypeSystem   // Deprecated, use UIButtonTypeSystem instead
 };
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UICommand.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h
--- /tmp/22092-5719/UIKit.framework/Headers/UICommand.h	2019-07-29 14:47:40.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UICommand.h	2019-07-24 20:02:03.000000000 -0400
@@ -11,19 +11,6 @@
 #import <UIKit/UIMenuElement.h>
 #import <UIKit/UIMenu.h>
 
-/** START OF V1 API, TO REMOVE **/
-
-typedef UIMenuElementState UICommandState;
-
-enum {
-    UICommandStateOff API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementStateOff", ios(13.0, 13.0)),
-    UICommandStateOn API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementStateOn", ios(13.0, 13.0)),
-    UICommandStateMixed API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementStateMixed", ios(13.0, 13.0)),
-    UICommandStateHidden API_DEPRECATED_WITH_REPLACEMENT("UIMenuElementAttributesHidden", ios(13.0, 13.0))
-};
-
-/** END OF V1 API, TO REMOVE **/
-
 typedef NS_OPTIONS(NSInteger, UIKeyModifierFlags) {
     UIKeyModifierAlphaShift     = 1 << 16,  // This bit indicates CapsLock
     UIKeyModifierShift          = 1 << 17,
@@ -253,6 +240,9 @@
 
 /// -- Group identifiers for View menu sections
 
+/// Show/Hide and Customize Toolbar group
+UIKIT_EXTERN const UIMenuIdentifier UIMenuToolbar API_AVAILABLE(ios(13.0));
+
 /// Fullscreen command group
 UIKIT_EXTERN const UIMenuIdentifier UIMenuFullscreen API_AVAILABLE(ios(13.0));
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIDiffableDataSource.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIDiffableDataSource.h	2019-07-29 14:47:40.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIDiffableDataSource.h	2019-07-25 17:53:00.000000000 -0400
@@ -106,7 +106,7 @@
 //         will log and/or assert to avoid deadlocks)
 
 - (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences;
-- (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences completion:(void(^ _Nullable)())completion;
+- (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences completion:(void(^ _Nullable)(void))completion;
 
 // convert IndexPath <-> ItemIdentifierType
 
@@ -142,7 +142,7 @@
 //         will log and/or assert to avoid deadlocks)
 
 - (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences;
-- (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences completion:(void(^ _Nullable)())completion;
+- (void)applySnapshot:(NSDiffableDataSourceSnapshot<SectionIdentifierType,ItemIdentifierType>*)snapshot animatingDifferences:(BOOL)animatingDifferences completion:(void(^ _Nullable)(void))completion;
 
 // convert IndexPath <-> ItemIdentifierType
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIImage.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIImage.h	2019-07-29 14:47:41.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIImage.h	2019-07-25 17:38:40.000000000 -0400
@@ -65,11 +65,14 @@
 UIKIT_EXTERN API_AVAILABLE(ios(2.0)) @interface UIImage : NSObject <NSSecureCoding> 
 
 /*
- * Retrieve a system symbol image with the specified name.
- * This will only return system symbol images. If you want a custom
- * symbol image as defined in your own catalogs, you should use -imageNamed:.
+ * Retrieve a system-provided image with the specified name.
+ * This will only return system-provided images. If you want a custom
+ * image as defined in your own catalogs, you should use +imageNamed:.
  *
- * Returns nil if an image with specified name doesnt' exist.
+ * UIKit applications on macOS may pass NSImageName values (defined in
+ * <AppKit/NSImage.h>) for the name to access macOS system images.
+ *
+ * Returns nil if an image with specified name doesn't exist.
  */
 + (nullable UIImage *)systemImageNamed:(NSString *)name API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 + (nullable UIImage *)systemImageNamed:(NSString *)name withConfiguration:(nullable UIImageConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
@@ -252,19 +255,18 @@
 - (nullable UIImage *)imageByApplyingSymbolConfiguration:(UIImageSymbolConfiguration *)configuration API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 
 
-- (UIImage *)imageWithTintColor:(UIColor *)color;
-- (UIImage *)imageWithTintColor:(UIColor *)color renderingMode:(UIImageRenderingMode)renderingMode;
+- (UIImage *)imageWithTintColor:(UIColor *)color API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
+- (UIImage *)imageWithTintColor:(UIColor *)color renderingMode:(UIImageRenderingMode)renderingMode API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0));
 
 @end
 
 @interface UIImage (PreconfiguredSystemImages)
 
-@property (class, readonly, strong) UIImage *actionsImage; // currently: white ellipsis on tinted filled circle
-@property (class, readonly, strong) UIImage *addImage; // currently: white + on green filled cirlce
-@property (class, readonly, strong) UIImage *closeImage; // currently: x-mark
-@property (class, readonly, strong) UIImage *removeImage; // currently: white - on red filled circle
-@property (class, readonly, strong) UIImage *checkmarkImage; // currently: white ✓ on tinted filled circle
-@property (class, readonly, strong) UIImage *strokedCheckmarkImage; // currently: white ✓ on tinted filled and white stroked circle
+@property (class, readonly, strong) UIImage *actionsImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white ellipsis on tinted filled circle
+@property (class, readonly, strong) UIImage *addImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white + on green filled cirlce
+@property (class, readonly, strong) UIImage *removeImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white - on red filled circle
+@property (class, readonly, strong) UIImage *checkmarkImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white ✓ on tinted filled circle
+@property (class, readonly, strong) UIImage *strokedCheckmarkImage API_AVAILABLE(ios(13.0),tvos(13.0),watchos(6.0)); // currently: white ✓ on tinted filled and white stroked circle
 
 @end
 
@@ -279,7 +281,7 @@
 #if __has_include(<UIKit/NSTextAttachment.h>)
 @interface NSTextAttachment (UIImage)
 
-+ (NSTextAttachment *)textAttachmentWithImage:(UIImage *)image;
++ (NSTextAttachment *)textAttachmentWithImage:(UIImage *)image API_AVAILABLE(ios(13.0),tvos(13.0));
 
 @end
 #endif
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIKeyCommand.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIKeyCommand.h	2019-07-29 14:47:40.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKeyCommand.h	2019-07-25 17:52:58.000000000 -0400
@@ -89,13 +89,19 @@
 // Key Commands with a discoverabilityTitle _will_ be discoverable in the UI.
 + (instancetype)keyCommandWithInput:(NSString *)input modifierFlags:(UIKeyModifierFlags)modifierFlags action:(SEL)action discoverabilityTitle:(NSString *)discoverabilityTitle API_DEPRECATED_WITH_REPLACEMENT("keyCommandWithInput:modifierFlags:action:", ios(9.0, 13.0));
 
-@end
-
-UIKIT_EXTERN API_DEPRECATED_WITH_REPLACEMENT("UIKeyCommand", ios(13.0, 13.0))  @interface UIMutableKeyCommand : UIKeyCommand
+// UICommand initializers are unavailable
++ (instancetype)commandWithTitle:(NSString *)title
+                           image:(nullable UIImage *)image
+                          action:(SEL)action
+                    propertyList:(nullable id)propertyList NS_UNAVAILABLE;
++ (instancetype)commandWithTitle:(NSString *)title
+                           image:(nullable UIImage *)image
+                          action:(SEL)action
+                    propertyList:(nullable id)propertyList
+                      alternates:(NSArray<UICommandAlternate *> *)alternates NS_UNAVAILABLE;
 
 @end
 
-
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIKit.apinotes /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes
--- /tmp/22092-5719/UIKit.framework/Headers/UIKit.apinotes	2019-07-09 21:45:16.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKit.apinotes	2019-07-23 02:26:28.000000000 -0400
@@ -1,3 +1,5 @@
+# This file is a superset of the apinotes containing UIKitCore and UIKitCore Clients (Sharing and DocumentManager)
+# Any changes not involving a UIKitCore clients API should be mirrored in UIKitCore.apinotes.
 #
 # Swift 3 specific notes are at the end of the file.
 # The following are notes applicable to Swift 3 and Swift 4.
@@ -14,12 +16,6 @@
 - Name: UITableViewDiffableDataSource
   SwiftName: UITableViewDiffableDataSourceReference
   SwiftImportAsNonGeneric: true
-- Name: UITableViewDiffableDataSourceCellProvider
-  SwiftName: UITableViewDiffableDataSourceReferenceCellProvider
-- Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
-  SwiftName: UICollectionViewDiffableDataSourceReferenceSupplementaryViewProvider
-- Name: UICollectionViewDiffableDataSourceCellProvider
-  SwiftName: UICollectionViewDiffableDataSourceReferenceCellProvider
 - Name: NSCollectionLayoutDimension
   Methods:
   - Selector: "fractionalWidthDimension:"
@@ -299,6 +295,11 @@
   - Selector: 'unregisterImageWithTraitCollection:'
     SwiftName: unregister(imageWith:)
     MethodKind: Instance
+- Name: UIImpactFeedbackGenerator
+  Methods:
+  - Selector: 'impactOccurredWithIntensity:'
+    SwiftName: impactOccurred(intensity:)
+    MethodKind: Instance
 - Name: UILocalizedIndexedCollation
   Methods:
   - Selector: 'sectionForSectionIndexTitleAtIndex:'
@@ -536,6 +537,8 @@
   - Selector: 'hasDifferentColorAppearanceComparedToTraitCollection:'
     MethodKind: Instance
     SwiftName: 'hasDifferentColorAppearance(comparedTo:)'
+- Name: UIFontPickerViewControllerConfiguration
+  SwiftName: UIFontPickerViewController.Configuration
 - Name: UIImage
   Methods:
   - Selector: 'imageNamed:'
@@ -735,6 +738,36 @@
   - Selector: 'textDraggableView:willAnimateLiftWithAnimator:session:'
     SwiftName: 'textDraggableView(_:willAnimateLiftWith:session:)'
     MethodKind: Instance
+- Name: UICollectionViewDelegate
+  Methods:
+  - Selector: 'collectionView:contextMenuConfigurationForItemAtIndexPath:'
+    SwiftName: 'collectionView(_:contextMenuConfigurationForItemAtIndexPath:)'
+    MethodKind: Instance
+  - Selector: 'collectionView:previewForHighlightingContextMenuWithConfiguration:'
+    SwiftName: 'collectionView(_:previewForHighlightingContextMenuWithConfiguration:)'
+    MethodKind: Instance
+  - Selector: 'collectionView:previewForDismissingContextMenuWithConfiguration:'
+    SwiftName: 'collectionView(_:previewForDismissingContextMenuWithConfiguration:)'
+    MethodKind: Instance
+- Name: UITableViewDelegate
+  Methods:
+  - Selector: 'tableView:contextMenuConfigurationForRowAtIndexPath:'
+    SwiftName: 'tableView(_:contextMenuConfigurationForRowAtIndexPath:)'
+    MethodKind: Instance
+  - Selector: 'tableView:previewForHighlightingContextMenuWithConfiguration:'
+    SwiftName: 'tableView(_:previewForHighlightingContextMenuWithConfiguration:)'
+    MethodKind: Instance
+  - Selector: 'tableView:previewForDismissingContextMenuWithConfiguration:'
+    SwiftName: 'tableView(_:previewForDismissingContextMenuWithConfiguration:)'
+    MethodKind: Instance
+- Name: UIContextMenuInteractionDelegate
+  Methods:
+  - Selector: 'contextMenuInteraction:previewForHighlightingMenuWithConfiguration:'
+    SwiftName: 'contextMenuInteraction(_:previewForHighlightingMenuWithConfiguration:)'
+    MethodKind: Instance
+  - Selector: 'contextMenuInteraction:previewForDismissingMenuWithConfiguration:'
+    SwiftName: 'contextMenuInteraction(_:previewForDismissingMenuWithConfiguration:)'
+    MethodKind: Instance
 Tags:
 - Name: NSTextLayoutOrientation
   SwiftName: NSLayoutManager.TextLayoutOrientation
@@ -873,6 +906,8 @@
   SwiftName: UIBarButtonItem.SystemItem
 - Name: UIBarButtonItemStyle
   SwiftName: UIBarButtonItem.Style
+- Name: UITabBarItemAppearanceStyle
+  SwiftName: UITabBarItemAppearance.Style
 - Name: UISearchBarIcon
   SwiftName: UISearchBar.Icon
 - Name: UISearchBarStyle
@@ -1009,11 +1044,11 @@
   SwiftName: UIWindowScene.DismissalAnimation
 Typedefs:
 - Name: UITableViewDiffableDataSourceCellProvider
-  SwiftName: UITableViewDiffableDataSourceReference.CellProvider
+  SwiftName: UITableViewDiffableDataSourceReferenceCellProvider
 - Name: UICollectionViewDiffableDataSourceSupplementaryViewProvider
-  SwiftName: UICollectionViewDiffableDataSourceReference.SupplementaryViewProvider
+  SwiftName: UICollectionViewDiffableDataSourceReferenceSupplementaryViewProvider
 - Name: UICollectionViewDiffableDataSourceCellProvider
-  SwiftName: UICollectionViewDiffableDataSourceReference.CellProvider
+  SwiftName: UICollectionViewDiffableDataSourceReferenceCellProvider
 - Name: NSAttributedStringDocumentAttributeKey
   SwiftName: NSAttributedString.DocumentAttributeKey
 - Name: NSAttributedStringDocumentReadingOptionKey
@@ -1503,8 +1538,8 @@
   SwiftName: UIAccessibility.invertColorsStatusDidChangeNotification
 - Name: UIAccessibilityMonoAudioStatusDidChangeNotification
   SwiftName: UIAccessibility.monoAudioStatusDidChangeNotification
-- Name: UIAccessibilityOnOffLabelsDidChangeNotification
-  SwiftName: UIAccessibility.onOffLabelsDidChangeNotification
+- Name: UIAccessibilityOnOffSwitchLabelsDidChangeNotification
+  SwiftName: UIAccessibility.onOffSwitchLabelsDidChangeNotification
 - Name: UIAccessibilityReduceMotionStatusDidChangeNotification
   SwiftName: UIAccessibility.reduceMotionStatusDidChangeNotification
 - Name: UIAccessibilityVideoAutoplayStatusDidChangeNotification
@@ -1645,6 +1680,8 @@
   SwiftName: accessibilitySpeechQueueAnnouncement
 - Name: UIAccessibilitySpeechAttributeIPANotation
   SwiftName: accessibilitySpeechIPANotation
+- Name: UIAccessibilitySpeechAttributeSpellOut
+  SwiftName: accessibilitySpeechSpellOut
 - Name: UIAccessibilityTextAttributeHeadingLevel
   SwiftName: accessibilityTextHeadingLevel
 - Name: UIAccessibilityTextAttributeCustom
@@ -1876,6 +1913,9 @@
     - Selector: "scopeBarButtonTitleTextAttributesForState:"
       MethodKind: Instance
       ResultType: "NSDictionary<NSString *, id> * _Nullable"
+    - Selector: "setShowsScopeBar:animated:"
+      SwiftName: setShowsScopeBar(_:animated:)
+      MethodKind: Instance
   - Name: UITextView
     Properties:
     - Name: typingAttributes
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIKitCore.h	2019-07-29 14:47:42.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-07-25 17:47:39.000000000 -0400
@@ -19,7 +19,7 @@
 #import <UIKit/UIAccessibilityContentSizeCategoryImageAdjusting.h>
 #endif
 
-#if TARGET_OS_UIKITFORMAC
+#if TARGET_OS_MACCATALYST
 #if __has_include(<UIKit/UIActivity.h>)
 #import <UIKit/UIActivity.h>
 #import <UIKit/UIActivityItemProvider.h>
@@ -233,6 +233,10 @@
 #import <UIKit/UIToolbarAppearance.h>
 #import <UIKit/UITabBarAppearance.h>
 
+#import <UIKit/UIActivityItemsConfigurationReading.h>
+#import <UIKit/UIActivityItemsConfiguration.h>
+#import <UIKit/UIResponder+UIActivityItemsConfiguration.h>
+
 #endif
 
 #import <UIKit/NSAttributedString.h>
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIPrintPageRenderer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIPrintPageRenderer.h	2019-07-29 14:47:40.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIPrintPageRenderer.h	2019-07-25 17:52:56.000000000 -0400
@@ -24,7 +24,7 @@
 
 @property(nonatomic,readonly) NSInteger numberOfPages;  // override point. page count. default is maximum page count needed for all formatters or 0
 
-@property(nullable,nonatomic,copy) NSArray<UIPrintFormatter *> *printFormatters;
+@property(nullable,atomic,copy) NSArray<UIPrintFormatter *> *printFormatters;
 - (nullable NSArray<UIPrintFormatter *> *)printFormattersForPageAtIndex:(NSInteger)pageIndex;
 - (void)addPrintFormatter:(UIPrintFormatter *)formatter startingAtPageAtIndex:(NSInteger)pageIndex;
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIResponder+UIActivityItemsConfiguration.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder+UIActivityItemsConfiguration.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIResponder+UIActivityItemsConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIResponder+UIActivityItemsConfiguration.h	2019-07-25 17:52:53.000000000 -0400
@@ -0,0 +1,26 @@
+#if (defined(USE_UIKIT_PUBLIC_HEADERS) && USE_UIKIT_PUBLIC_HEADERS) || !__has_include(<UIKitCore/UIResponder+UIActivityItemsConfiguration.h>)
+//
+//  UIResponder+UIActivityItemsConfiguration.h
+//  UIKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIResponder.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol UIActivityItemsConfigurationReading;
+
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos)
+@interface UIResponder (UIActivityItemsConfiguration)
+
+@property (nonatomic, strong, nullable) id<UIActivityItemsConfigurationReading> activityItemsConfiguration API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos, watchos);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <UIKitCore/UIResponder+UIActivityItemsConfiguration.h>
+#endif
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIScene.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScene.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIScene.h	2019-07-29 14:47:41.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScene.h	2019-07-25 17:44:56.000000000 -0400
@@ -24,7 +24,7 @@
 - (instancetype)initWithSession:(UISceneSession *)session connectionOptions:(UISceneConnectionOptions *)connectionOptions NS_DESIGNATED_INITIALIZER;
 
 #pragma mark - Session
-// The existing representation which references this UIInterface instance
+// The existing representation which references this UIScene instance
 @property (nonatomic, readonly) UISceneSession *session;
 
 #pragma mark - Delegate
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UISceneSession.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneSession.h
--- /tmp/22092-5719/UIKit.framework/Headers/UISceneSession.h	2019-07-29 14:47:40.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UISceneSession.h	2019-07-25 17:53:01.000000000 -0400
@@ -19,6 +19,8 @@
 // If nil is provided for the name, the first matching instance of the provided sessionType is used.
 // If no matching name is found, or no descriptions of the provided sessionType exist in your Info.plist,
 // then an instance with a nil canvasSubclass, delegateClass, and storyboard is returned.
+// The name parameter passed in is used to lookup a predefined configuration from your app's Info.plist.
+// the returned UISceneConfiguration instance is not guarenteed to share the value of the parameter.
 + (instancetype)configurationWithName:(nullable NSString *)name sessionRole:(UISceneSessionRole)sessionRole;
 - (instancetype)initWithName:(nullable NSString *)name sessionRole:(UISceneSessionRole)sessionRole NS_DESIGNATED_INITIALIZER;
 
@@ -42,8 +44,9 @@
 
 @property (nonatomic, readonly) NSString *persistentIdentifier;
 
-// depending on the device's current data storage class, the following property may not be immediately available
-@property (nonatomic, readonly, nullable) NSUserActivity *stateRestorationActivity;
+// The initial value of stateRestorationActivity may not be immediately available when the scene
+// is connected, depending on the app's default protection class and the lock state of the device.
+@property (nonatomic, nullable, strong) NSUserActivity *stateRestorationActivity;
 
 // objects must be plist types
 @property (nonatomic, nullable, copy) NSDictionary<NSString *, id> *userInfo;
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIScreen.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIScreen.h	2019-07-29 14:47:41.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIScreen.h	2019-07-24 20:02:04.000000000 -0400
@@ -70,6 +70,12 @@
 
 @property (readonly) NSInteger maximumFramesPerSecond  API_AVAILABLE(ios(10.3)); // The maximumFramesPerSecond this screen is capable of
 
+// The latency of the display hardware associated with this screen.
+// Can be used along with CoreAudio devices' kAudioDeviceLatencyProperty to
+// achieve A/V sync when writing custom video playback software.
+// Will be `0` if display latency has not been calibrated by the user.
+@property(nonatomic, readonly) CFTimeInterval calibratedLatency API_AVAILABLE(ios(13.0));
+
 @property (nullable, nonatomic, weak, readonly) id<UIFocusItem> focusedItem API_AVAILABLE(ios(10.0)); // Returns the focused item for this screen's focus system. Use UIFocusSystem's focusedItem property instead – this property will be deprecated in a future release.
 @property (nullable, nonatomic, weak, readonly) UIView *focusedView API_AVAILABLE(ios(9.0)); // If focusedItem is not a view, this returns that item's containing view. Otherwise they are equal. Use UIFocusSystem's focusedItem property instead – this property will be deprecated in a future release.
 @property (readonly, nonatomic) BOOL supportsFocus API_AVAILABLE(ios(9.0));
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UITabBarAppearance.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarAppearance.h
--- /tmp/22092-5719/UIKit.framework/Headers/UITabBarAppearance.h	2019-07-29 14:47:41.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITabBarAppearance.h	2019-07-25 17:46:40.000000000 -0400
@@ -55,6 +55,8 @@
 
 - (instancetype)initWithCoder:(NSCoder *)coder NS_DESIGNATED_INITIALIZER;
 
+- (instancetype)copy;
+
 /// Reset this appearance to that of the given layout.
 - (void)configureWithDefaultForStyle:(UITabBarItemAppearanceStyle)style;
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UITextView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h
--- /tmp/22092-5719/UIKit.framework/Headers/UITextView.h	2019-07-29 14:47:42.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UITextView.h	2019-07-25 17:53:00.000000000 -0400
@@ -90,7 +90,7 @@
 @property(null_resettable, nonatomic, copy) NSDictionary<NSAttributedStringKey,id> *linkTextAttributes API_AVAILABLE(ios(7.0));
 
 // When turned on, this changes the rendering scale of the text to match the standard text scaling and preserves the original font point sizes when the contents of the text view are copied to the pasteboard.  Apps that show a lot of text content, such as a text viewer or editor, should turn this on and use the standard text scaling.
-@property (nonatomic) BOOL usesStandardTextScaling;
+@property (nonatomic) BOOL usesStandardTextScaling API_AVAILABLE(ios(13.0));
 
 @end
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIViewController.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIViewController.h	2019-07-29 14:47:41.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIViewController.h	2019-07-25 17:56:16.000000000 -0400
@@ -508,6 +508,15 @@
 
 @end
 
+@interface UIViewController (UIPerformsActions)
+
+/// Determines whether the receiver continues to respond to actions while it is presenting a view controller modally.
+///
+/// Defaults to YES. You can change the default return value by providing a value for UIViewControllerPerformsActionsWhilePresentingModally in your Info.plist file.
+@property (nonatomic, readonly) BOOL performsActionsWhilePresentingModally API_AVAILABLE(ios(13.0), tvos(13.0));
+
+@end
+
 @class NSExtensionContext;
 
 @interface UIViewController(NSExtensionAdditions) <NSExtensionRequestHandling>
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIWindow.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindow.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIWindow.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindow.h	2019-07-25 17:55:38.000000000 -0400
@@ -27,6 +27,9 @@
 // changing the UIWindowScene may be an expensive operation and should not be done in performance-sensitive code
 @property(nullable, nonatomic, weak) UIWindowScene *windowScene API_AVAILABLE(ios(13.0));
 
+// Indicates whether content should drive the size of arbitrarily resizable windows (which are currently present only on macOS).
+@property(nonatomic, setter=setCanResizeToFitContent:) BOOL canResizeToFitContent API_AVAILABLE(macCatalyst(13.0));
+
 @property(nonatomic,strong) UIScreen *screen API_AVAILABLE(ios(3.2));  // default is [UIScreen mainScreen]. changing the screen may be an expensive operation and should not be done in performance-sensitive code
 - (void)setScreen:(UIScreen *)screen API_DEPRECATED_WITH_REPLACEMENT("setWindowScene:", ios(3.2, 13.0));
 
diff -ruN /tmp/22092-5719/UIKit.framework/Headers/UIWindowScene.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindowScene.h
--- /tmp/22092-5719/UIKit.framework/Headers/UIWindowScene.h	2019-07-29 14:47:41.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIWindowScene.h	2019-07-25 17:52:55.000000000 -0400
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-@class UIScreen, UIWindow, UIWindowSceneDelegate, UISceneDestructionRequestOptions, CKShareMetadata;
+@class UIScreen, UIWindow, UIWindowSceneDelegate, UISceneDestructionRequestOptions, CKShareMetadata, UISceneSizeRestrictions;
 
 UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UIWindowScene : UIScene
 
@@ -22,6 +22,9 @@
 @property (nonatomic, readonly) id<UICoordinateSpace> coordinateSpace;
 @property (nonatomic, readonly) UITraitCollection *traitCollection;
 
+// Restrictions which the system should use when resizing the scene. This property will be NULL on platforms which don't support scene resize, else a mutable object is returned which the client may customize.
+@property (nonatomic, readonly, nullable) UISceneSizeRestrictions *sizeRestrictions API_AVAILABLE(ios(13.0));
+
 #pragma mark Window management
 // The array of all windows associated with this UIWindowScene
 @property (nonatomic, readonly) NSArray<UIWindow *> *windows;
@@ -65,6 +68,17 @@
 @property (nonatomic, readwrite) UIWindowSceneDismissalAnimation windowDismissalAnimation;
 @end
 
+UIKIT_EXTERN API_AVAILABLE(ios(13.0)) @interface UISceneSizeRestrictions : NSObject
+
+// Clients should never make one of these directly. See -[UIWindowScene sizeRestrictions].
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, assign) CGSize minimumSize;
+@property (nonatomic, assign) CGSize maximumSize;
+
+@end
+
 NS_ASSUME_NONNULL_END
 
 #else

```