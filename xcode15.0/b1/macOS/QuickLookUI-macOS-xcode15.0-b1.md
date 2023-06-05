#QuickLookUI.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewItem.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewItem.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewItem.h	2023-03-09 19:07:02
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewItem.h	2023-05-24 04:37:40
@@ -7,32 +7,48 @@
 
 #import <Foundation/Foundation.h>
 
-/*!
- * @abstract The QLPreviewItem protocol declares the methods that a QLPreviewPanel  instance uses to access the contents of a given item.
+/**
+ A protocol that defines a set of properties you implement to make a preview of your application’s content.
+ 
+ Implement the properties in this protocol to make your application’s content visible in a Quick Look preview. Use  <doc://com.apple.documentation/documentation/quicklook/qlpreviewcontroller> to display a Quick Look preview on iOS, ``QLPreviewPanel`` and ``QLPreviewView`` on macOS.
+ 
+ The properties in the ``QLPreviewItem`` protocol are also declared as a category on the ``NSURL`` class. As a result, you can use <doc://com.apple.documentation/documentation/foundation/nsurl> objects directly as preview items — provided that you want to use the default titles of those items. The default title for an NSURL object is the last path component of an item’s URL.
+ To supply custom titles for preview objects, implement a class conforming to this protocol, supplying the title with the ``previewItemTitle`` property.
  */
 NS_AVAILABLE_MAC(10_6)
 @protocol QLPreviewItem <NSObject>
 
 @required
 
-/*!
- * @abstract The URL of the item to preview.
- * @discussion The URL must be a file URL. Return nil if the item is not available for preview (The Preview Panel or View will then display the Loading view).
+/**
+ The URL of the item to preview.
+
+ <doc://com.apple.documentation/documentation/quicklook/qlpreviewcontroller> uses this property to get an item’s URL. In typical use, you’d implement a getter method in your preview item class to provide this value.
+ 
+ The value of this property must be a file-type URL.
+ 
+ If the item isn’t available for preview, this property’s getter method should return ``nil``. In this case, the <doc://com.apple.documentation/documentation/quicklook/qlpreviewcontroller> displays a “loading” view. Use <doc://com.apple.documentation/documentation/quicklook/qlpreviewcontroller/1617011-refreshcurrentpreviewitem> to reload the item once the URL content is available.
  */
 @property(readonly) NSURL * previewItemURL;
 
 @optional
 
-/*!
- * @abstract The item's title this will be used as apparent item title.
- * @discussion The title replaces the default item display name. This property is optional.
+/**
+ The title to display for the preview item.
+ 
+ If you don’t implement a getter method for this property, or if your method returns ``nil``, Quick Look examines the URL or content of the previewed item to determine an appropriate title. Return a ``non-nil`` value for this property to provide a custom title.
  */
 @property(readonly) NSString * previewItemTitle;
 
-/*!
- * @abstract The preview display state (e.g.: visible page).
- * @discussion The display state is an opaque object used by the Preview Panel and Preview Views. This property is optional.
- */
+/// The display state for the preview item.
+///
+/// The display state is an opaque object used by the preview panel. You
+/// typically use the ``QuickLookUI/QLPreviewPanel`` method
+/// ``QuickLookUI/QLPreviewPanel/displayState`` to retrieve the display state
+/// which you save for later use in the preview item. This way you can preserve
+/// the display state when the panel moves from or to another controller.
+///
+///  This property is optional.
 @property(readonly) id previewItemDisplayState;
 
 
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewPanel.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewPanel.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewPanel.h	2023-03-09 19:07:02
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewPanel.h	2023-05-24 04:37:40
@@ -22,6 +22,21 @@
  *      gets its content. QLPreviewPanel can also have a delegate.
  */
 
+
+/// A class that implements the Quick Look preview panel to display a preview of
+/// a list of items.
+///
+/// Every application has a single shared instance of
+/// ``QuickLookUI/QLPreviewPanel`` accessible through
+/// ``QuickLookUI/QLPreviewPanel/sharedPreviewPanel``. The preview panel follows
+/// the responder chain and adapts to the first responder willing to control it.
+/// A preview panel controller provides the content through methods defined in
+/// the ``QuickLookUI/QLPreviewPanelDataSource`` protocol.
+///
+/// You can’t subclass ``QuickLookUI/QLPreviewPanel``; you can, however,
+/// customize its behavior using a ``QuickLookUI/QLPreviewPanel/delegate``. See
+/// the ``QuickLookUI/QLPreviewPanelDelegate`` protocol for the methods to
+/// customize a preview panel’s behavior.
 NS_CLASS_AVAILABLE_MAC(10_6)
 @interface QLPreviewPanel : NSPanel
 {
@@ -33,14 +48,21 @@
  * Getting the Preview Panel
  */
 
-/*!
- * @abstract Returns the QLPreviewPanel instance, creating it if it doesn�t exist yet.
- */
+/// Returns the shared Quick Look preview panel instance.
+///
+/// This method creates the panel if it doesn’t exist yet. Use
+/// ``QuickLookUI/QLPreviewPanel/sharedPreviewPanelExists`` if you want to
+/// determine whether the panel exists without creating it.
+///
+/// - Returns: The shared Quick Look preview panel instance for the application.
 + (QLPreviewPanel *)sharedPreviewPanel;
 
-/*!
- * @abstract Returns YES if the shared Preview Panel has been created, NO if it hasn�t..
- */
+/// Returns a Boolean value that indicates whether the system has created a
+/// shared Quick Look preview panel.
+///
+/// - Returns: <doc://com.apple.documentation/documentation/objectivec/yes> if
+/// the shared Quick Look preview panel instance has been created, otherwise
+/// <doc://com.apple.documentation/documentation/objectivec/no>.
 + (BOOL)sharedPreviewPanelExists;
 
 /*
@@ -51,12 +73,23 @@
  * @abstract The current first responder accepting to control the Preview Panel.
  * @discussion You should never change preview panel state (delegate, datasource, etc.) if you are not controlling it.
  */
+
+/// The current first responder accepting to control the preview panel.
+///
+/// You should never change the preview panel’s state (for example, its
+/// delegate, datasource, and so on) if you aren’t controlling it.
 @property(readonly) id currentController;
 
 /*!
  * @abstract Asks the Preview Panel to update its current controller.
  * @discussion The Preview Panel automatically updates its controller (by searching the responder chain) whenever the main or key window changes. Invoke updateController if the responder chain changes without explicit notice.
  */
+
+/// Asks the preview panel to update its current controller.
+///
+/// The preview panel automatically updates its controller (by searching the
+/// responder chain) whenever the main or key window changes. You should only
+/// invoke this method if the responder chain changes without explicit notice.
 - (void)updateController;
 
 /*
@@ -66,32 +99,59 @@
 /*!
  * @abstract The Preview Panel data source.
  */
+
+/// The preview panel data source.
 @property(assign) id <QLPreviewPanelDataSource> dataSource;
 
 /*!
  * @abstract Asks the Preview Panel to reload its data from its data source.
  * @discussion This method does not refresh the visible item if it has not changed.
  */
+
+/// Asks the preview panel to reload its data from its data source.
+///
+/// This method doesn’t refresh the visible item if it hasn’t changed.
 - (void)reloadData;
 
 /*!
  * @abstract Asks the Preview Panel to recompute the preview of the currently previewed item.
  */
+
+/// Asks the preview panel to recompute the preview of the current preview item.
 - (void)refreshCurrentPreviewItem;
 
 /*!
  * @abstract The index of the currently previewed item in the preview panel or NSNotFound if there is none.
  */
+
+/// The index of the current preview item.
+///
+/// The value is `NSNotFound` if there’s no current preview item.
 @property NSInteger currentPreviewItemIndex;
 
 /*!
  * @abstract The currently previewed item in the preview panel or nil if there is none.
  */
+
+/// The currently previewed item.
+///
+/// The value is `nil` if there’s no current preview item.
 @property(readonly) id <QLPreviewItem> currentPreviewItem;
 
 /*!
  * @abstract The current panel's display state.
  */
+
+/// The preview panel’s display state.
+///
+/// This property is an opaque object that Quick Look uses to get and set the
+/// current display state of the preview. The display state could be, for
+/// example, the currently displayed page, the zoom factor on an image, or the
+/// position in a movie.
+///
+/// You can use this property to get and save the current display state of the
+/// preview before switching to another. This saving allows you to restore a
+/// preview later on when the user switches back to it.
 @property(retain) id displayState;
 
 /*
@@ -101,6 +161,11 @@
 /*!
  * @abstract The Preview Panel delegate.
  */
+
+/// The delegate object that controls the preview panel’s behavior.
+///
+/// The class assigned as the delegate should conform to the
+/// ``QuickLookUI/QLPreviewPanelDelegate`` protocol.
 @property(assign) id /** <QLPreviewPanelDelegate>*/ delegate;
 
 /*
@@ -111,16 +176,43 @@
  * @abstract Enters full screen mode.
  * @discussion If panel is not on-screen, the panel will go directly to full screen mode.
  */
+
+/// Instructs the panel to enter full screen mode.
+///
+/// If the panel isn’t onscreen, the panel goes directly to full screen mode.
+///
+/// The panel chooses the appropriate screen depending on where the panel is or,
+/// if entering fullscreen directly, where the panel zooms from.
+///
+/// - Parameters:
+///   - screen: This parameter isn’t currently used—pass `nil`.
+///
+///   - options: This parameter isn’t currently used—pass `nil`.
+///
+/// - Returns: <doc://com.apple.documentation/documentation/objectivec/yes> if
+/// the panel was able to enter full screen mode; otherwise,
+/// <doc://com.apple.documentation/documentation/objectivec/no>.
 - (BOOL)enterFullScreenMode:(NSScreen *)screen withOptions:(NSDictionary *)options;
 
 /*!
  * @abstract Exits full screen mode.
  */
+
+/// Instructs the panel to exit full screen mode.
+///
+/// - Parameters:
+///   - options: This parameter isn’t used — pass `nil`.
 - (void)exitFullScreenModeWithOptions:(NSDictionary *)options;
 
 /*!
  * @abstract YES if the panel is currently open and in full screen mode.
  */
+
+/// The property that indicates whether the panel is in full screen mode.
+///
+/// The value is <doc://com.apple.documentation/documentation/objectivec/yes> if
+/// the panel is currently open and in full screen mode; otherwise it’s
+/// <doc://com.apple.documentation/documentation/objectivec/no>.
 @property(readonly, getter=isInFullScreenMode) BOOL inFullScreenMode;
 
 @end
@@ -159,6 +251,9 @@
 /*!
  * @abstract The QLPreviewPanelDataSource protocol declares the methods that the Preview Panel uses to access the contents of its data source object.
  */
+
+/// A protocol that the Quick Look preview panel uses to access the contents of
+/// its data source object.
 @protocol QLPreviewPanelDataSource
 
 @required
@@ -168,6 +263,13 @@
  * @param panel The Preview Panel.
  * @result The number of items.
  */
+
+/// Returns the number of items that the preview panel should preview.
+///
+/// - Parameters:
+///   - panel: The preview panel.
+///
+/// - Returns: The number of items the preview panel should display.
 - (NSInteger)numberOfPreviewItemsInPreviewPanel:(QLPreviewPanel *)panel;
 
 /*!
@@ -176,6 +278,15 @@
  * @param index The index of the item to preview.
  * @result An item conforming to the QLPreviewItem protocol.
  */
+
+/// Returns the item that the preview panel should preview at a given index.
+///
+/// - Parameters:
+///   - panel: The preview panel.
+///
+///   - index: The index of the item to preview.
+///
+/// - Returns: The item that the preview panel should preview at index `index`.
 - (id <QLPreviewItem>)previewPanel:(QLPreviewPanel *)panel previewItemAtIndex:(NSInteger)index;
 
 @end
@@ -186,6 +297,11 @@
  */
 
 
+
+/// A protocol for the delegate of the Quick Look preview panel.
+///
+/// You can implement these methods to perform custom tasks in response to
+/// events in the preview panel.
 @protocol QLPreviewPanelDelegate <NSWindowDelegate>
 
 @optional
@@ -195,6 +311,20 @@
  * @result Returns NO if the receiver did not handle the event.
  * 
  */
+
+/// Handles an event that the preview panel receives, but doesn’t handle.
+///
+/// The preview panel invokes this optional method when it receives an event it
+/// doesn’t handle.
+///
+/// - Parameters:
+///   - panel: The preview panel.
+///
+///   - event: The event that the preview panel wasn’t able to handle.
+///
+/// - Returns: <doc://com.apple.documentation/documentation/objectivec/yes> if
+/// the receiver handled the event; otherwise,
+/// <doc://com.apple.documentation/documentation/objectivec/no>.
 - (BOOL)previewPanel:(QLPreviewPanel *)panel handleEvent:(NSEvent *)event;
 
 /*
@@ -205,6 +335,21 @@
  * @abstract Invoked when the preview panel opens or closes to provide a zoom effect.
  * @discussion Return NSZeroRect if there is no origin point, this will produce a fade of the panel. The coordinates are screen based.
  */
+
+/// Returns the screen rectangle for a given preview item.
+///
+/// The system invokes this optional method when the preview panel opens or
+/// closes to provide a zoom effect. You should return — in screen coordinates —
+/// the rectangle that displays the specified preview item.
+///
+/// - Parameters:
+///   - panel: The preview panel.
+///
+///   - item: The preview item for which the screen rectangle is required.
+///
+/// - Returns: The screen rectangle for the given preview item. Return
+/// <doc://com.apple.documentation/documentation/foundation/nszerorect> if there
+/// is no origin point (this will produce a fade of the panel).
 - (NSRect)previewPanel:(QLPreviewPanel *)panel sourceFrameOnScreenForPreviewItem:(id <QLPreviewItem>)item;
 
 /*!
@@ -212,6 +357,24 @@
  * @param contentRect The rect within the image that actually represents the content of the document. For example, for icons the actual rect is generally smaller than the icon itself. It should be expressed in points.
  * @discussion Return an image the panel will crossfade with when opening or closing. You can specify the actual "document" content rect in the image in contentRect.
  */
+
+/// Returns the image to use for the transition zoom effect for a given item.
+///
+/// The system invokes this optional method when the preview panel opens or
+/// closes to provide a smooth transition when zooming. The return type of the
+/// function should be an instance of
+/// <doc://com.apple.documentation/documentation/appkit/nsimage>.
+///
+/// - Parameters:
+///   - panel: The preview panel.
+///
+///   - item: The item the system is previewing.
+///
+/// - contentRect: The rectangle within a preview image that actually represents
+/// the content of the document. For icons, the actual rectangle is typically
+/// smaller than the icon itself.
+///
+/// - Returns: The image to use for the transition zoom effect for the `item`.
 - (id)previewPanel:(QLPreviewPanel *)panel transitionImageForPreviewItem:(id <QLPreviewItem>)item contentRect:(NSRect *)contentRect;
 
 @end
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewView.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewView.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewView.h	2023-03-09 19:07:02
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewView.h	2023-05-24 04:37:40
@@ -13,8 +13,19 @@
 @class QLPreviewViewReserved;
 
 NS_ENUM_AVAILABLE_MAC(10_7)
+/// Styles for a Preview View.
 typedef NS_ENUM(NSUInteger, QLPreviewViewStyle) {
+    
+    /// Provides the default preview style for larger, full-sized previews.
+    ///
+    /// The default style for a ``QuickLookUI/QLPreviewView`` object. Use this
+    /// style should for larger, full-size previews.
     QLPreviewViewStyleNormal = 0,
+
+    /// Provides a compact preview style suited for smaller previews or inspectors.
+    ///
+    /// A more compact style for a ``QuickLookUI/QLPreviewView`` object. Use this
+    /// style for smaller previews or inspectors.
     QLPreviewViewStyleCompact = 1
 };
 
@@ -22,6 +33,8 @@
  * @abstract A QLPreviewView shows a preview of an item.
  */
 
+
+/// A Quick Look preview of an item that you can embed into your view hierarchy.
 NS_CLASS_AVAILABLE_MAC(10_6)
 @interface QLPreviewView : NSView
 {
@@ -32,27 +45,78 @@
 /*!
  * @discussion This is the designated initializer
  */
+
+/// Creates a preview view with the provided frame and style.
+///
+/// This is the designated initializer for the `QLPreviewView` class.
+///
+/// - Parameters:
+///   - frame: The frame rectangle for the initialized `QLPreviewView` object.
+///   - style: The desired style for the `QLPreviewView` object. For a list of
+/// possible styles, see ``QuickLookUI/QLPreviewViewStyle``.
+///
+/// - Returns: Returns a `QLPreviewView` object with the designated frame and
+/// style.
 - (id)initWithFrame:(NSRect)frame style:(QLPreviewViewStyle)style AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
  * @abstract Equivalent to initWithFrame:style: with style being QLPreviewViewStyleNormal
  */
+
+/// Creates a preview view with the provided frame.
+///
+/// Calling this method is equivalent to calling
+/// ``QuickLookUI/QLPreviewView/initWithFrame:style:`` with the `style`
+/// parameter being ``QuickLookUI/QLPreviewViewStyle/QLPreviewViewStyleNormal``.
+///
+/// - Parameters:
+///   - frame: The frame rectangle for the initialized `QLPreviewView` object.
+///
+/// - Returns: Returns a `QLPreviewView` object with the designated frame and
+/// the default style.
 - (id)initWithFrame:(NSRect)frame;
 
 /*!
  * @abstract The item to preview.
  */
+
+/// The item to preview.
+///
+/// Quick Look requires Items you wish to conform to the
+/// <doc://com.apple.documentation/documentation/quicklook/qlpreviewitem>
+/// protocol. When you set this property, the ``QuickLookUI/QLPreviewView``
+/// loads the preview asynchronously. Due to this asynchronous behavior, don’t
+/// assume that the preview is ready immediately after assigning it to this
+/// property.
 @property(retain) id <QLPreviewItem> previewItem;
 
 /*!
  * @abstract Asks the Preview view to recompute the preview of the currently previewed item.
  */
+
+/// Updates the preview to display the currently previewed item.
+///
+/// When you modify the object that the
+/// ``QuickLookUI/QLPreviewView/previewItem`` property points to, call this
+/// method to generate and display the new preview.
 - (void)refreshPreviewItem;
 
 /*!
  * @abstract The current display state (e.g. visible page) of the preview item.
  * @discussion The display state is an opaque object used by the Preview Panel and Preview Views.
  */
+
+/// The current display state of the
+/// <doc://com.apple.documentation/documentation/quicklookui/qlpreviewview/1504747-previewitem>.
+///
+/// This property is an opaque object that Quick Look uses to get and set the
+/// current display state of the preview. The display state could be, for
+/// example, the currently displayed page, the zoom factor on an image, or the
+/// position in a movie.
+///
+/// You can use this property to get and save the current display state of the
+/// preview before switching to another. This saving allows you to restore a
+/// preview later on when the user switches back to it.
 @property(retain) id displayState;
 
 /*!
@@ -61,13 +125,39 @@
  @discussion The application is required to call close when the receiver is no longer needed if shouldCloseWithWindow is NO.
  The close method will be called automatically when the window closes if shouldCloseWithWindow is YES.
  */
+
+/// Closes the view, releasing the current preview item.
+///
+/// Once a ``QuickLookUI/QLPreviewView`` is closed, it won’t accept any more
+/// preview items. You only need to call this method if
+/// ``QuickLookUI/QLPreviewView/shouldCloseWithWindow`` is set to
+/// <doc://com.apple.documentation/documentation/objectivec/no>. If you don’t
+/// close a ``QuickLookUI/QLPreviewView`` when you are done using it, your app
+/// will leak memory.
 - (void)close;
 
 /*!
  @abstract Set whether the receiver closes when its window closes (see discussion of -close).
  */
+
+/// A Boolean value that determines whether the preview should close when its
+/// window closes.
+///
+/// The default value of this property is
+/// <doc://com.apple.documentation/documentation/objectivec/yes>, which means
+/// that the preview automatically closes when its window closes. If you set
+/// this property to
+/// <doc://com.apple.documentation/documentation/objectivec/no>, close the
+/// preview by calling the ``QuickLookUI/QLPreviewView/close`` method when
+/// finished with it. Once you close a ``QuickLookUI/QLPreviewView``, it won’t
+/// accept any more preview items.
 @property BOOL shouldCloseWithWindow;
 
+
+/// A Boolean value that determines whether the preview starts automatically.
+///
+/// Set this property to allow previews of movie files to start playback
+/// automatically when displayed.
 @property BOOL autostarts;
 
 @end
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewingController.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewingController.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewingController.h	2023-03-09 19:07:03
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuickLookUI.framework/Headers/QLPreviewingController.h	2023-05-24 04:37:40
@@ -14,9 +14,10 @@
 @class QLPreviewReply;
 @class QLFilePreviewRequest;
 
+/// A type that defines a block used to load a Quick Look preview item.
 typedef void(^QLPreviewItemLoadingBlock)(NSError * _Nullable error) API_DEPRECATED("Use void (^)(NSError * _Nullable) instead", macos(10.13,10.14)) API_UNAVAILABLE(ios, watchos, tvos);
 
-/**
+/*
  For view based previews, the view controller that implements the QLPreviewingController protocol must at least implement one of the two following methods:
  -[QLPreviewingController preparePreviewOfSearchableItemWithIdentifier:queryString:completionHandler:], to generate previews for Spotlight searchable items.
  -[QLPreviewingController preparePreviewOfFileAtURL:completionHandler:], to generate previews for file URLs.
@@ -28,43 +29,46 @@
  
  For data-based previews, subclass QLPreviewProvider which conforms to this protocol.
  */
+
+/**
+ A protocol for implementing a custom controller to create previews of files.
+ 
+ A controller that implements the <doc://com.apple.documentation/documentation/quicklook/qlpreviewingcontroller> protocol must at least implement <doc://com.apple.documentation/documentation//quicklook/qlpreviewingcontroller/2882042-preparepreviewofsearchableitem> or <doc://com.apple.documentation/documentation/quicklook/qlpreviewingcontroller/2867936-preparepreviewoffile>.
+ */
 QL_EXPORT @protocol QLPreviewingController <NSObject>
 
 @optional
 
 /**
- @abstract
- Use this method to prepare the content of the view controller with the data that the searchable item represents.
- 
- @discussion
- This method will be called only once. It will be called in the main thread before presenting the view controller.
- Heavy work potentially blocking the main thread should be avoided in this method.
- 
- @param identifier The identifier of the CSSearchableItem the user interacted with in Spotlight.
- @param queryString The query string the user entered in Spotlight before interacting with the CSSearchableItem.
- @param handler The completion handler should be called whenever the view is ready to be displayed. A loading spinner will be shown until the handler is called.
- It can be called asynchronously after the method has returned.
+ Prepares the preview for a file by using the data from Spotlight’s searchable item.
+
+ The operating system calls this method only once from the main thread before it presents the previewing controller. To avoid blocking the main thread, don’t perform long-running or resource-intensive work.
+ - Parameters:
+    - identifier: The identifier of the searchable item.
+    - queryString: A search string to associate with the searchable item.
+    - handler: A completion handler that notifies the platform that a preview is available. The operating system shows a loading spinner, so call the handler as soon as possible. You can call the completion handler asynchronously after returning from the callback.
  */
 - (void)preparePreviewOfSearchableItemWithIdentifier:(NSString *)identifier queryString:(NSString * _Nullable)queryString completionHandler:(void (^)(NSError * _Nullable))handler NS_SWIFT_NAME(preparePreviewOfSearchableItem(identifier:queryString:completionHandler:));
 
 /**
- @abstract
- Use this method to prepare the content of the view controller with the given file URL.
+ Prepares the preview of a file at the specified file’s URL.
 
- @discussion
- This method will be called only once. It will be called in the main thread before presenting the view controller.
- Heavy work potentially blocking the main thread should be avoided in this method.
- 
- @param url The URL of the file the user is about to preview.
- @param handler The completion handler should be called whenever the view is ready to be displayed. A loading spinner will be shown until the handler is called.
- It can be called asynchronously after the method has returned.
- */
+ The operating system calls this method only once from the main thread before it presents the previewing controller. To avoid blocking the main thread, don’t perform long-running or resource-intensive work.
+
+ When preparing and displaying the view controller, avoid holding open a file descriptors while the user is previewing the file.
+
+ - Parameters:
+    - url: The URL of the file to preview.
+    - handler: A completion handler that notifies the platform that a preview is available. The operating system shows a loading spinner, so call the handler as soon as possible. You can call the completion handler asynchronously after returning from the callback.
+  */
 - (void)preparePreviewOfFileAtURL:(NSURL *)url completionHandler:(void (^)(NSError * _Nullable))handler NS_SWIFT_NAME(preparePreviewOfFile(at:completionHandler:));
 
 /**
- @abstract Use this method to provide a QLPreviewReply that provides preview in the form of NSData, NSURL, PDFDocument, or a drawing into a context.
- @param request An object which contains information about the preview that should be provided. It contains the URL of the file to provide a preview for.
- @param handler Call the completion handler with a QLPreviewReply if you can provide a preview, or with an NSError if you cannot. If an error is passed or reply is nil, a generic preview will be provided instead. The handler can be called asynchronously after the method has returned.
+ Prepares the preview of a file identified within a file preview request.
+
+ - Parameters:
+    - request: The file preview request that identifies the content to preview.
+    - handler: The closure to call with a <doc://com.apple.documentation/documentation/quicklook/qlpreviewreply> for the system to display as the preview.
  */
 - (void)providePreviewForFileRequest:(QLFilePreviewRequest*)request completionHandler:(void (^)(QLPreviewReply * _Nullable reply, NSError * _Nullable error))handler NS_SWIFT_NAME(providePreview(for:completionHandler:));
 @end

```