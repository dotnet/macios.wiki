#UIKit.framework
https://github.com/dotnet/macios/pull/26271

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2026-06-28 01:27:40
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UIApplication.h	2026-07-11 04:58:10
@@ -95,7 +95,7 @@
 @property(nonatomic,getter=isIdleTimerDisabled)       BOOL idleTimerDisabled;	  // default is NO
 
 - (BOOL)openURL:(NSURL*)url API_DEPRECATED_WITH_REPLACEMENT("openURL:options:completionHandler:", ios(2.0, 10.0)) API_UNAVAILABLE(visionos, watchos);
-- (BOOL)canOpenURL:(NSURL *)url API_AVAILABLE(ios(3.0)) NS_SWIFT_NONISOLATED;
+- (BOOL)canOpenURL:(NSURL *)url API_DEPRECATED("Prefer attempting to open URLs and handling any failures", ios(3.0, 27.0), visionos(1.0, 27.0), tvos(9.0, 27.0)) API_UNAVAILABLE(watchos) NS_SWIFT_NONISOLATED;
 
 // Options are specified in the section below for openURL options. An empty options dictionary will result in the same
 // behavior as the older openURL call, aside from the fact that this is asynchronous and calls the completion handler rather
@@ -165,6 +165,25 @@
 // Return the size category
 @property(nonatomic,readonly) UIContentSizeCategory preferredContentSizeCategory API_AVAILABLE(ios(7.0));
 
+/// A Boolean value that indicates whether the system prefers that the app reduce its resource usage.
+///
+/// When this value is `YES`, the system has entered a state where it would prefer apps to scale back resource-intensive work.
+///
+/// Use this to avoid or reduce expensive work. For example:
+///
+/// - Gate or simplify resource-intensive UI, such as 3D or AR viewers, advanced camera modes, or live effects.
+/// - Choose lighter-weight paths, such as lower-resolution assets or fewer simultaneous operations.
+/// - Defer or shrink non-essential background work, such as prefetching or precomputation.
+///
+/// Avoid performing or scheduling expensive work in response to changes in this property, as this could worsen resource usage.
+///
+/// - Tip: For in-memory caching, consider using ``NSCache`` with ``NSPurgeableData``, which automatically evicts entries under system memory pressure.
+///   Use `systemPrefersReducedResourceUsage` for higher-level decisions that ``NSCache`` cannot make on its own.
+///
+/// To respond to changes in views, read the ``UITraitCollection/systemPrefersReducedResourceUsage`` trait.
+/// From other contexts, observe ``UIApplication/systemPrefersReducedResourceUsageDidChangeNotification`` and re-read this property.
+@property (nonatomic, readonly) BOOL systemPrefersReducedResourceUsage API_AVAILABLE(ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos);
+
 #pragma mark -- UIScene --
 // All of the currently connected UIScene instances
 @property(nonatomic, readonly) NSSet<UIScene *> *connectedScenes API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos);
@@ -566,6 +585,15 @@
 
 UIKIT_EXTERN NSNotificationName const UIApplicationProtectedDataWillBecomeUnavailable    API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(watchos) NS_SWIFT_NONISOLATED;
 UIKIT_EXTERN NSNotificationName const UIApplicationProtectedDataDidBecomeAvailable       API_AVAILABLE(ios(4.0)) API_UNAVAILABLE(watchos) NS_SWIFT_NONISOLATED;
+
+/// A notification that posts when ``UIApplication/systemPrefersReducedResourceUsage`` changes.
+///
+/// The object of the notification is the `UIApplication` object.
+/// The `userInfo` dictionary is empty. Re-read `systemPrefersReducedResourceUsage` to get the new value.
+///
+/// Use this notification to re-read the value and adjust the scheduling of future work, the same way the property is read proactively.
+/// Avoid performing or scheduling expensive work directly in the handler, as this could worsen resource usage.
+UIKIT_EXTERN NSNotificationName const UIApplicationSystemPrefersReducedResourceUsageDidChangeNotification API_AVAILABLE(ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos) NS_SWIFT_NONISOLATED NS_SWIFT_NAME(UIApplication.systemPrefersReducedResourceUsageDidChangeNotification);
 
 /// UserInfo contains a ``NSURL`` with launch URL to open
 UIKIT_EXTERN UIApplicationLaunchOptionsKey const UIApplicationLaunchOptionsURLKey NS_SWIFT_NAME(url) API_DEPRECATED("Use UIScene lifecycle and UIScene.ConnectionOptions.URLContexts instead.", ios(3.0, 26.0), tvos(9.0, 26.0), visionos(1.0, 26.0)) API_UNAVAILABLE(watchos);
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h	2026-07-02 03:12:12
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITextInputTraits.h	2026-07-16 02:39:01
@@ -104,6 +104,17 @@
 } API_AVAILABLE(ios(18.0)) API_UNAVAILABLE(watchos);
 
 //
+// UITextGrammarCheckingType
+//
+// Controls whether grammar checking is enabled or disabled during typing.
+//
+typedef NS_ENUM(NSInteger, UITextGrammarCheckingType) {
+    UITextGrammarCheckingTypeDefault,
+    UITextGrammarCheckingTypeNo,
+    UITextGrammarCheckingTypeYes,
+} API_AVAILABLE(ios(27.0));
+
+//
 // UIKeyboardType
 //
 // Requests that a particular keyboard type be displayed when a text widget
@@ -249,6 +260,8 @@
 @property(nonatomic) UITextInlinePredictionType inlinePredictionType API_AVAILABLE(ios(17.0)) API_UNAVAILABLE(watchos); // default is UITextInlinePredictionTypeDefault
 // Controls whether math expression completion is enabled or disabled during typing
 @property(nonatomic) UITextMathExpressionCompletionType mathExpressionCompletionType API_AVAILABLE(ios(18.0)); // default is UITextMathExpressionCompletionTypeDefault
+// This property controls whether grammar checking is enabled or disabled during typing
+@property(nonatomic) UITextGrammarCheckingType grammarCheckingType API_AVAILABLE(ios(27.0));  // default is UITextGrammarCheckingTypeDefault
 
 @property(nonatomic) UIKeyboardType keyboardType;                         // default is UIKeyboardTypeDefault
 @property(nonatomic) UIKeyboardAppearance keyboardAppearance;             // default is UIKeyboardAppearanceDefault
@@ -331,9 +344,18 @@
 UIKIT_EXTERN UITextContentType const UITextContentTypeCreditCardExpirationYear  API_AVAILABLE(ios(17.0)) API_UNAVAILABLE(watchos);
 UIKIT_EXTERN UITextContentType const UITextContentTypeCreditCardType            API_AVAILABLE(ios(17.0)) API_UNAVAILABLE(watchos);
 
-/// eSIM activation
+// MARK: eSIM activation
+
+/// A property that defines the content in a text input area to contain an embedded identity document number for an eSIM. This content type requires clients to have Carrier eSIM entitlements.
 UIKIT_EXTERN UITextContentType const UITextContentTypeCellularEID               API_AVAILABLE(ios(17.4)) API_UNAVAILABLE(watchos);
+/// A property that defines the content in a text input area to contain an international mobile equipment identity number for an eSIM. This content type requires clients to have Carrier eSIM entitlements.
 UIKIT_EXTERN UITextContentType const UITextContentTypeCellularIMEI              API_AVAILABLE(ios(17.4)) API_UNAVAILABLE(watchos);
+/// A property that defines the content in a text input area to contain an international mobile equipment identity number 1 for an eSIM. This content type requires clients to have Carrier eSIM entitlements.
+UIKIT_EXTERN UITextContentType const UITextContentTypeCellularIMEI1             API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(watchos);
+/// A property that defines the content in a text input area to contain an international mobile equipment identity number 2 for an eSIM. This content type requires clients to have Carrier eSIM entitlements.
+UIKIT_EXTERN UITextContentType const UITextContentTypeCellularIMEI2             API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(watchos);
+/// A property that defines the content in a text input area to contain a network access license for an eSIM. This content type requires clients to have Carrier eSIM entitlements.
+UIKIT_EXTERN UITextContentType const UITextContentTypeCellularNAL               API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(watchos);
 
 NS_HEADER_AUDIT_END(nullability, sendability)
 
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITrait.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITrait.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITrait.h	2026-07-02 03:12:14
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITrait.h	2026-07-11 04:17:16
@@ -131,6 +131,10 @@
 @interface UITraitResolvesNaturalAlignmentWithBaseWritingDirection : NSObject <UIObjectTraitDefinition> // Bool
 @end
 
+UIKIT_EXTERN API_AVAILABLE(ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos) NS_REFINED_FOR_SWIFT
+@interface UITraitSystemPrefersReducedResourceUsage : NSObject <UINSIntegerTraitDefinition> // Bool
+@end
+
 NS_HEADER_AUDIT_END(nullability, sendability)
 
 #else
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h	2026-07-02 03:27:02
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UITraitCollection.h	2026-07-11 04:43:34
@@ -123,6 +123,28 @@
 /// When set to ``true``, the resolved visual alignment is determined by the resolved base writing direction; otherwise, it is using the user’s preferred language.
 @property (nonatomic, readonly) BOOL resolvesNaturalAlignmentWithBaseWritingDirection API_AVAILABLE(ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
 
++ (UITraitCollection *)traitCollectionWithSystemPrefersReducedResourceUsage:(BOOL)systemPrefersReducedResourceUsage API_AVAILABLE(ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos) NS_REFINED_FOR_SWIFT;
+
+
+/// A Boolean value that indicates whether the system prefers that the app reduce its resource usage.
+///
+/// When this value is `YES`, the system has entered a state where it would prefer apps to scale back resource-intensive work.
+/// The default value is `NO`.
+///
+/// Use this to avoid or reduce expensive work. For example:
+///
+/// - Gate or simplify resource-intensive UI, such as 3D or AR viewers, advanced camera modes, or live effects.
+/// - Choose lighter-weight paths, such as lower-resolution assets or fewer simultaneous operations.
+/// - Defer or shrink non-essential background work, such as prefetching or precomputation.
+///
+/// Avoid performing or scheduling expensive work in response to changes in this property, as this could worsen resource usage.
+///
+/// - Tip: For in-memory caching, consider using ``NSCache`` with ``NSPurgeableData``, which automatically evicts entries under system memory pressure.
+///   Use `systemPrefersReducedResourceUsage` for higher-level decisions that ``NSCache`` cannot make on its own.
+///
+/// For point-in-time reads from contexts without a trait environment, use ``UIApplication/systemPrefersReducedResourceUsage``.
+@property (nonatomic, readonly) BOOL systemPrefersReducedResourceUsage API_AVAILABLE(ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos) NS_REFINED_FOR_SWIFT;
+
 @end
 
 
@@ -159,6 +181,7 @@
 @property (nonatomic) UITabAccessoryEnvironment tabAccessoryEnvironment API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(visionos, tvos, watchos);
 @property (nonatomic) UISplitViewControllerLayoutEnvironment splitViewControllerLayoutEnvironment API_AVAILABLE(ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
 @property (nonatomic) BOOL resolvesNaturalAlignmentWithBaseWritingDirection API_AVAILABLE(ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+@property (nonatomic) BOOL systemPrefersReducedResourceUsage API_AVAILABLE(ios(27.0), tvos(27.0), visionos(27.0)) API_UNAVAILABLE(watchos);
 @end
 
 typedef void (^UITraitMutations)(id<UIMutableTraits> mutableTraits) API_AVAILABLE(ios(17.0), tvos(17.0)) API_UNAVAILABLE(watchos);
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UIWritingToolsCoordinator.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UIWritingToolsCoordinator.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UIWritingToolsCoordinator.h	2026-07-02 03:27:07
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/UIKit.framework/Headers/UIWritingToolsCoordinator.h	2026-07-11 04:17:22
@@ -8,6 +8,7 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIInteraction.h>
+#import <UIKit/UITextInput.h>
 #import <UIKit/UITextInputTraits.h>
 
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
@@ -364,6 +365,32 @@
     /// ``UIWritingToolsCoordinator/Delegate/writingToolsCoordinator(_:replaceRange:inContext:proposedText:reason:animationParameters:completion:)``
     /// method, update your view’s text storage without animating the change.
     UIWritingToolsCoordinatorTextReplacementReasonNoninteractive, // an unanimated replacement prompted from writing tools, perhaps copied from the overlay-panel experience, perhaps a reverted rewrite or individual proofreading suggestion, and so forth
+
+    /// An option to replace the text in your view when a grammar suggestion
+    /// is accepted.
+    ///
+    /// When the user interacts with a grammar issue and the UI is shown,
+    /// and the option to accept a suggestion is chosen, this reason will be
+    /// used. Update your view's text storage without animating the change.
+    UIWritingToolsCoordinatorTextReplacementReasonAccepted API_AVAILABLE(ios(27.0)) = 2, // a replacement from grammar presentation, representing acceptance of a proposed suggestion
+
+    /// An option to replace the text in your view when a grammar suggestion
+    /// is rejected.
+    ///
+    /// When the user interacts with a grammar issue and the UI is shown,
+    /// and the option to ignore a suggestion is chosen, this reason will be
+    /// used. Update your view's text storage without animating the change.
+    /// In addition, use ``ignoreGrammarRange`` on ``UITextChecker``
+    /// to make sure that the suggestion will continue to be ignored.
+    UIWritingToolsCoordinatorTextReplacementReasonRejected API_AVAILABLE(ios(27.0)) = 3, // a replacement from grammar presentation, representing rejection of a proposed suggestion, which should subsequently be ignored
+
+    /// An option to replace the text in your view when a grammar suggestion
+    /// is temporarily shown to preview the proposed change in the text.
+    ///
+    /// When the user interacts with a grammar issue and the UI is shown,
+    /// in some cases the suggestion needs to be shown temporarily.
+    /// Update your view's text storage without animating the change.
+    UIWritingToolsCoordinatorTextReplacementReasonTemporary API_AVAILABLE(ios(27.0)) = 4, // a replacement from grammar presentation, representing a temporary preview of a proposed suggestion
 } API_AVAILABLE(ios(18.2), visionos(2.4)) API_UNAVAILABLE(tvos, watchos) NS_SWIFT_NAME(UIWritingToolsCoordinator.TextReplacementReason);
 
 /// Options that indicate how much of your content Writing Tools requested.
@@ -437,9 +464,66 @@
     /// also prepare any other animations you need. Writing Tools uses a preview
     /// object you provide to animate the insertion of the text.
     UIWritingToolsCoordinatorTextAnimationInsert, // The amimation effect for washing in replacement text from a Writing Tools delivery
+
+    /// The animation effect that Writing Tools performs on grammar issues
+    /// when they are first indicated.
+    ///
+    /// When preparing for this animation, hide the portion of the text for
+    /// which the grammar issue is going to be indicated. When finishing
+    /// the animation, show the text again.
+    UIWritingToolsCoordinatorTextAnimationIndicateGrammar API_AVAILABLE(ios(27.0)) = 10, // the animation effect performed on grammar issues when they are first indicated; when preparing, hide the text, and when finishing, show it again
 } API_AVAILABLE(ios(18.2), visionos(2.4)) API_UNAVAILABLE(tvos, watchos) NS_SWIFT_NAME(UIWritingToolsCoordinator.TextAnimation);
 
-UIKIT_EXTERN 
+/// Use the `UIWritingToolsCoordinator.TextDecoration` constants to determine
+/// the type of decoration to be applied to a preview for grammar animation.
+/// The grammar animation needs previews of the text of the issue in two forms,
+/// without and with the grammar indication underline applied. If you use
+/// grammar animation, you must implement the delegate method
+/// ``UIWritingToolsCoordinator/Delegate/writingToolsCoordinator(_:requestsPreviewFor:of:in:textDecoration:completion:)``
+/// to provide both forms of previews, based on the specified decoration.
+typedef NS_ENUM(NSInteger, UIWritingToolsCoordinatorTextDecoration) {
+    /// Requests a preview of the text without any additional decoration.
+    ///
+    UIWritingToolsCoordinatorTextDecorationNone,
+
+    /// Requests a preview of the text with the grammar indication underline.
+    ///
+    UIWritingToolsCoordinatorTextDecorationGrammarUnderline,
+} API_AVAILABLE(ios(27.0)) NS_SWIFT_NAME(UIWritingToolsCoordinator.TextDecoration);
+
+@interface UIWritingToolsCoordinator (GrammarPresentation)
+
+// Grammar presentation support
+
+/// Used to support the presentation of grammar issues in text. When an issue
+/// is first identified and indicated, call this to have it animated.
+///
+/// The context should be large enough to contain the range being indicated,
+/// and the range should be the range of the issue within the context. Returns a
+/// UUID that can be used to cancel the animation, or nil if the animation cannot
+/// be performed. Calls delegate methods to prepare for the animation (which
+/// should hide the text), request previews (with and without underlines), and
+/// finish the animation (which should show the text).
+- (nullable NSUUID *)startTextAnimation:(UIWritingToolsCoordinatorTextAnimation)textAnimation forRange:(NSRange)range inContext:(UIWritingToolsCoordinatorContext *)context writingDirection:(NSWritingDirection)writingDirection API_AVAILABLE(ios(27.0)) NS_SWIFT_NAME(startTextAnimation(_:for:in:writingDirection:));
+
+/// Used to support the presentation of grammar issues in text. If it is
+/// necessary to cancel the animation of one or more issues, call this
+/// to cancel theanimations.
+///
+/// The UUIDs passed in should be those returned when starting the
+/// animations. To cancel all ahimations, use ``stopWritingTools`` instead.
+- (void)cancelTextAnimationsWithIdentifiers:(NSArray <NSUUID *> *)identifiers API_AVAILABLE(ios(27.0)) NS_SWIFT_NAME(cancelTextAnimations(identifiers:));
+
+/// Used to support the presentation of grammar issues in text. When
+/// the user interacts with an issue, call this to bring up the relevant UI.
+///
+/// Pass in context and range to identify the issue the user selected.
+/// Returns NO if the UI cannot be brought up.
+- (BOOL)showGrammarPresentationForRange:(NSRange)range inContext:(UIWritingToolsCoordinatorContext *)context API_AVAILABLE(ios(27.0));
+
+@end
+
+UIKIT_EXTERN
 API_AVAILABLE(ios(18.2), visionos(2.4)) API_UNAVAILABLE(tvos, watchos)
 NSString *UIWritingToolsCoordinatorTextAnimationDebugDescription(UIWritingToolsCoordinatorTextAnimation animationType);
 
@@ -970,6 +1054,39 @@
 /// your view’s content. For example, it moves to the ``UIWritingToolsCoordinator/State/interactiveStreaming``
 /// state when it’s making changes to your view’s text storage.
 - (void)writingToolsCoordinator:(UIWritingToolsCoordinator *)writingToolsCoordinator willChangeToState:(UIWritingToolsCoordinatorState)newState completion:(void(^)(void))completion;
+
+// Grammar presentation support
+
+/// Asks the delegate for preview images for the specified text.
+///
+/// To support grammar animation, the delegate should provide previews for the
+/// relevant text, as with the required ``requestsPreviewFor`` method, but
+/// in this case showing the text with the specified decoration applied. The
+/// grammar animation needs previews of the text of the issue in two forms,
+/// without and with the grammar indication underline applied. If you use
+/// grammar animation, you must implement this delegate method to provide
+/// them, based on the specified decoration.
+#if !TARGET_OS_WATCH
+- (void)writingToolsCoordinator:(UIWritingToolsCoordinator *)writingToolsCoordinator requestsPreviewForTextAnimation:(UIWritingToolsCoordinatorTextAnimation)textAnimation ofRange:(NSRange)range inContext:(UIWritingToolsCoordinatorContext *)context textDecoration:(UIWritingToolsCoordinatorTextDecoration)textDecoration completion:(void(^)(UITargetedPreview * _Nullable))completion API_AVAILABLE(ios(27.0)) NS_SWIFT_ASYNC_NAME(writingToolsCoordinator(_:previewFor:range:context:textDecoration:));
+#endif
+
+/// Asks the delegate for information about grammar issues in the specified context.
+///
+/// To support the grammar presentation UI, the delegate should provide information
+/// about the identified and currently indicated grammar issues in the specified context.
+/// The elements of the results array should be ``NSTextCheckingResult``
+/// objects of grammar type, of the sort that are returned from grammar checking,
+/// with ranges relative to the context. If you use grammar presentation, you must
+/// implement this delegate method to provide them.
+- (void)writingToolsCoordinator:(UIWritingToolsCoordinator *)writingToolsCoordinator requestsGrammarResultsForContext:(UIWritingToolsCoordinatorContext *)context completion:(void(^)(NSArray<NSTextCheckingResult *> *results))completion API_AVAILABLE(ios(27.0)) NS_SWIFT_ASYNC_NAME(writingToolsCoordinator(_:grammarResultsFor:));
+
+/// Notifies the delegate when the user chooses to disable grammar checking.
+///
+/// To support the grammar presentation UI, the delegate is notified if the user
+/// chooses the option provided in the grammar presentation UI to disable grammar
+/// checking for the view. If you use grammar presentation, you should implement
+/// this method to respond to that action.
+- (void)writingToolsCoordinator:(UIWritingToolsCoordinator *)writingToolsCoordinator setGrammarCheckingEnabled:(BOOL)enabled API_AVAILABLE(ios(27.0));
 
 
 // Deprecated. Not called in iOS 18.4 or visionOS 2.4 or later

```