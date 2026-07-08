#AutomaticAssessmentConfiguration.framework
https://github.com/dotnet/macios/pull/25985
https://github.com/dotnet/macios/pull/25824

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAppleMenuItem.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAppleMenuItem.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAppleMenuItem.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAppleMenuItem.h	2026-05-23 04:39:41
@@ -0,0 +1,41 @@
+//
+//  AEAppleMenuItem.h
+//  AutomaticAssessmentConfiguration
+//
+//  Copyright © 2026 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <AutomaticAssessmentConfiguration/AEVisibility.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE_BEGIN(macos(27.0), macCatalyst(27.0))
+API_UNAVAILABLE_BEGIN(ios)
+
+/// Identifies an item in the Apple menu.
+///
+/// Use these constants with ``AEAssessmentConfiguration/allowedAppleMenuItems``
+/// to control which Apple menu items are visible during an assessment session.
+///
+/// - Note: ``AEAppleMenuItemAboutThisMac`` is always visible during assessment
+///   sessions regardless of configuration.
+typedef NSString *AEAppleMenuItem NS_TYPED_ENUM NS_SWIFT_NAME(AEAppleMenuItem);
+
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemAboutThisMac;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemAppStore;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemForceQuit;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemLocation;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemLockScreen;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemLogout;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemRecent;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemRestart;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemShutDown;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemSleep;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemSystemInformation;
+AE_VISIBLE AEAppleMenuItem const AEAppleMenuItemSystemSettings;
+
+API_UNAVAILABLE_END
+API_AVAILABLE_END
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAssessmentConfiguration.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAssessmentConfiguration.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAssessmentConfiguration.h	2026-04-18 23:20:33
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAssessmentConfiguration.h	2026-05-23 04:39:41
@@ -6,6 +6,9 @@
 //
 
 #import <AutomaticAssessmentConfiguration/AEVisibility.h>
+#import <AutomaticAssessmentConfiguration/AEAppleMenuItem.h>
+#import <AutomaticAssessmentConfiguration/AEMenuBarItem.h>
+#import <AutomaticAssessmentConfiguration/AEUserAccountType.h>
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -43,11 +46,20 @@
 ///
 /// ### Allowing accessibility
 ///
+/// - ``allowsAccessibilityAlternativeInputMethods``
+/// - ``allowsAccessibilityBackgroundSounds``
+/// - ``allowsAccessibilityHoverText``
 /// - ``allowsAccessibilityKeyboard``
 /// - ``allowsAccessibilityLiveCaptions``
+/// - ``allowsAccessibilityLiveSpeech``
 /// - ``allowsAccessibilityReader``
 /// - ``allowsAccessibilitySpeech``
+/// - ``allowsAccessibilitySwitchControl``
 /// - ``allowsAccessibilityTypingFeedback``
+/// - ``allowsAccessibilityVoiceControl``
+/// - ``allowsAccessibilityVoiceOver``
+/// - ``allowsAccessibilityZoom``
+/// - ``allowsAccessibilitySpokenContent``
 /// - ``allowsDictation``
 ///
 /// ### Allowing typing assistance
@@ -147,12 +159,34 @@
 ///
 /// By turning on Enable Dictation (General > Keyboard in the Settings app on iOS and iPadOS), users can speak into their device and have the words they speak converted to text. An assessment session disables this feature by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsDictation`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
 ///
-@property (nonatomic, assign) BOOL allowsDictation API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst);
+@property (nonatomic, assign) BOOL allowsDictation API_AVAILABLE(ios(14.0), macos(27.0), macCatalyst(27.0));
 
-/// A Boolean value that indicates whether to allow alternative input methods in the Accessibility Keyboard during an assessment.
+/// A Boolean value that indicates whether to allow alternative input methods for accessibility features during an assessment.
 ///
-/// Users can enable the Accessibility Keyboard in the Settings app (Accessibility > Keyboard > Accessibility Keyboard) to access an on-screen keyboard with alternative input methods. An assessment session disables alternative input methods in the Accessibility Keyboard by default, but you can allow them by setting ``AEAssessmentConfiguration/allowsAccessibilityKeyboard`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+/// When the Accessibility Keyboard or Switch Control is enabled, alternative input methods such as Dwell Control may be available. An assessment session disables these alternative input methods by default, but you can allow them by setting ``AEAssessmentConfiguration/allowsAccessibilityAlternativeInputMethods`` to `YES` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
 ///
+/// - Note: This property only takes effect when ``AEAssessmentConfiguration/allowsAccessibilityKeyboard`` or ``AEAssessmentConfiguration/allowsAccessibilitySwitchControl`` is `YES`.
+///
+@property (nonatomic, assign) BOOL allowsAccessibilityAlternativeInputMethods API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether to allow Background Sounds during an assessment.
+///
+/// Users can enable Background Sounds in the Settings app (Accessibility > Audio & Visual > Background Sounds) to play ambient sounds that can mask unwanted environmental noise. An assessment session disables Background Sounds by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsAccessibilityBackgroundSounds`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsAccessibilityBackgroundSounds API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether to allow Hover Text during an assessment.
+///
+/// Users can enable Hover Text in the Settings app (Accessibility > Zoom > Hover Text) to magnify text under the pointer. An assessment session **does not** disable Hover Text by default, but you can disable it by setting ``AEAssessmentConfiguration/allowsAccessibilityHoverText`` to `NO` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsAccessibilityHoverText API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether to allow the Accessibility Keyboard during an assessment.
+///
+/// Users can enable the Accessibility Keyboard in the Settings app (Accessibility > Keyboard > Accessibility Keyboard) to access an on-screen keyboard. An assessment session **does not** disable the Accessibility Keyboard by default, but you can disable it by setting ``AEAssessmentConfiguration/allowsAccessibilityKeyboard`` to `NO` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+/// - Note: To allow the full Accessibility Keyboard with alternative input methods (such as Dwell Control), you must also set ``AEAssessmentConfiguration/allowsAccessibilityAlternativeInputMethods`` to `YES`.
+///
 @property (nonatomic, assign) BOOL allowsAccessibilityKeyboard API_AVAILABLE(macos(26.1), macCatalyst(26.1)) API_UNAVAILABLE(ios);
 
 /// A Boolean value that indicates whether to allow Live Captions during an assessment.
@@ -161,6 +195,12 @@
 ///
 @property (nonatomic, assign) BOOL allowsAccessibilityLiveCaptions API_AVAILABLE(ios(26.1), macCatalyst(26.1), macos(26.1));
 
+/// A Boolean value that indicates whether to allow Live Speech during an assessment.
+///
+/// Users can enable Live Speech in the Settings app (Accessibility > Speech > Live Speech) to type what they want to say and have it spoken aloud. An assessment session disables Live Speech by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsAccessibilityLiveSpeech`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsAccessibilityLiveSpeech API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
 /// A Boolean value that indicates whether to allow the Accessibility Reader during an assessment.
 ///
 /// Users can enable the Accessibility Reader in the Settings app (Accessibility > Read & Speak > Accessibility Reader) to have text content formatted or read aloud. An assessment session disables the Accessibility Reader by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsAccessibilityReader`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
@@ -178,12 +218,44 @@
 ///
 @property (nonatomic, assign) BOOL allowsAccessibilitySpeech API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(macos, macCatalyst);
 
+/// A Boolean value that indicates whether to allow Spoken Content during an assessment.
+///
+/// Users can enable Spoken Content in the Settings app (Accessibility > Spoken Content) to have text read aloud. This includes Speak Selection, Speak Screen, and related features. An assessment session disables Spoken Content by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsAccessibilitySpokenContent`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsAccessibilitySpokenContent API_AVAILABLE(ios(27.0), macos(27.0), macCatalyst(27.0));
+
+/// A Boolean value that indicates whether to allow Switch Control during an assessment.
+///
+/// Users can enable Switch Control in the Settings app (Accessibility > Switch Control) to control their device using adaptive switches. An assessment session **does not** disable Switch Control by default, but you can disable it by setting ``AEAssessmentConfiguration/allowsAccessibilitySwitchControl`` to `NO` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+/// - Note: To allow Switch Control with alternative input methods (such as Dwell Control), you must also set ``AEAssessmentConfiguration/allowsAccessibilityAlternativeInputMethods`` to `YES`.
+///
+@property (nonatomic, assign) BOOL allowsAccessibilitySwitchControl API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
 /// A Boolean value that indicates whether to allow accessibility typing feedback during an assessment.
 ///
 /// Users can enable typing feedback features in the Settings app (Accessibility > Keyboards & Typing > Typing Feedback)  to receive audio feedback when typing. An assessment session disables these accessibility typing feedback features by default, but you can allow them by setting ``AEAssessmentConfiguration/allowsAccessibilityTypingFeedback`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
 ///
 @property (nonatomic, assign) BOOL allowsAccessibilityTypingFeedback API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, macCatalyst);
 
+/// A Boolean value that indicates whether to allow Voice Control during an assessment.
+///
+/// Users can enable Voice Control in the Settings app (Accessibility > Voice Control) to control their device using voice commands. An assessment session **does not** disable Voice Control by default, but you can disable it by setting ``AEAssessmentConfiguration/allowsAccessibilityVoiceControl`` to `NO` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsAccessibilityVoiceControl API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether to allow VoiceOver during an assessment.
+///
+/// Users can enable VoiceOver in the Settings app (Accessibility > VoiceOver) to receive spoken descriptions of on-screen elements and gestures for navigating the interface. An assessment session **does not** disable VoiceOver by default, but you can disable it by setting ``AEAssessmentConfiguration/allowsAccessibilityVoiceOver`` to `NO` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsAccessibilityVoiceOver API_AVAILABLE(ios(27.0), macCatalyst(27.0), macos(27.0));
+
+/// A Boolean value that indicates whether to allow Zoom during an assessment.
+///
+/// Users can enable Zoom in the Settings app (Accessibility > Zoom) to magnify the screen. An assessment session **does not** disable Zoom by default, but you can disable it by setting ``AEAssessmentConfiguration/allowsAccessibilityZoom`` to `NO` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsAccessibilityZoom API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
 /// A Boolean value that indicates whether to allow password autofill during an assessment.
 ///
 /// Users can store passwords for use with Password Autofill by turning on the feature in the Settings app (General > Passwords > AutoFill Passwords). An assessment session disables Password Autofill by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsPasswordAutoFill`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
@@ -206,9 +278,112 @@
 
 /// A Boolean value that indicates whether to allow the emoji keyboard during an assessment.
 ///
-/// Users can access the emoji keyboard by tapping the emoji button on the keyboard. An assessment session disables access to the emoji keyboard by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsEmojiKeyboard`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+/// Users can access the emoji keyboard by tapping the emoji button on the keyboard (iOS) or through the Edit menu and keyboard shortcuts (macOS). An assessment session disables access to the emoji keyboard by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsEmojiKeyboard`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
 ///
-@property (nonatomic, assign) BOOL allowsEmojiKeyboard API_AVAILABLE(ios(26.4)) API_UNAVAILABLE(macos, macCatalyst);
+@property (nonatomic, assign) BOOL allowsEmojiKeyboard API_AVAILABLE(ios(26.4), macos(27.0), macCatalyst(27.0));
+
+#pragma mark System Services
+
+/// A Boolean value that indicates whether to allow user script execution during an assessment.
+///
+/// User scripts, such as AppleScripts or Automator workflows, can automate tasks on the system. An assessment session disables user script execution by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsUserScriptExecution`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsUserScriptExecution API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+#pragma mark Text Input
+
+/// A Boolean value that indicates whether to allow autofill during an assessment.
+///
+/// Users can enable autofill in System Settings (Passwords > Password Options > AutoFill Passwords and Passkeys). An assessment session disables autofill by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsAutoFill`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsAutoFill API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether to allow Chinese and Japanese structural input during an assessment.
+///
+/// Chinese and Japanese structural input methods allow users to enter characters using component-based input. An assessment session disables structural input by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsStructuralInput`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsStructuralInput API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+#pragma mark User Interface
+
+/// The set of allowed directories and files that participants can access during an assessment.
+///
+/// By default, participants have restricted file system access. Use this property to specify file URLs to directories and files that should be accessible during the assessment session.
+///
+/// The default value is `nil`, which preserves the default unrestricted access behavior.
+///
+@property (nonatomic, copy, nullable) NSSet<NSURL *> *allowedDirectoriesAndFiles API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether to allow the Dock during an assessment.
+///
+/// An assessment session hides the Dock by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsDock`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsDock API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether to allow the menu bar during an assessment.
+///
+/// An assessment session hides the menu bar by default, but you can allow it by setting ``AEAssessmentConfiguration/allowsMenuBar`` to `true` in the ``AEAssessmentConfiguration`` instance that you use to initialize a session.
+///
+@property (nonatomic, assign) BOOL allowsMenuBar API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// The set of allowed Apple menu items during an assessment.
+///
+/// By default, all Apple menu items are restricted during an assessment. Use this property
+/// to specify which menu items should be accessible.
+///
+/// - Note: ``AEAppleMenuItemAboutThisMac`` is always visible during assessment sessions regardless of configuration.
+@property (nonatomic, copy, nullable) NSSet<AEAppleMenuItem> *allowedAppleMenuItems API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// The set of menu bar items that should remain visible during an assessment.
+///
+/// When `allowsMenuBar` is `true`, the menu bar is restricted to only the items
+/// specified in this set. If this property is `nil`, all menu bar items are allowed
+/// (unrestricted menu bar).
+///
+/// - Note: This property only takes effect when `allowsMenuBar` is `true`.
+@property (nonatomic, copy, nullable) NSSet<AEMenuBarItem> *allowedMenuBarItems API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether only participant applications are allowed to run during an assessment.
+///
+@property (nonatomic, assign) BOOL allowOnlyParticipantsToRun API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+#pragma mark Enablement Requirements
+
+/// A Boolean value that indicates whether the assessment allows Lockdown Mode to be active.
+///
+/// When set to `false`, the assessment session will only start if Lockdown Mode is not enabled on the device. This requirement is not enforced by default.
+///
+@property (nonatomic, assign) BOOL allowLockdownMode API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether the assessment allows iCloud Private Relay to be active.
+///
+/// When set to `false`, the assessment session will only start if iCloud Private Relay is not enabled. This requirement is not enforced by default.
+///
+@property (nonatomic, assign) BOOL allowPrivateRelay API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether the device must be managed to start an assessment.
+///
+/// When set to `true`, the assessment session will only start if the device is enrolled in a Mobile Device Management (MDM) solution. This requirement is disabled by default.
+///
+@property (nonatomic, assign) BOOL requiresManagedDevice API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether System Integrity Protection (SIP) must be enabled to start an assessment.
+///
+/// When set to `true`, the assessment session will only start if System Integrity Protection is enabled on the device. This requirement is disabled by default.
+///
+@property (nonatomic, assign) BOOL requiresSIP API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// A Boolean value that indicates whether only a single user account must be logged in to start an assessment.
+///
+/// When set to `true`, the assessment session will only start if there is exactly one user account logged in on the device. This requirement is disabled by default.
+///
+@property (nonatomic, assign) BOOL requiresSingleUser API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
+
+/// Specifies the type of user account required to start an assessment.
+///
+/// This property defines the account requirement for starting an assessment session. Set it to `.standard` to require a non-administrator account, `.guest` to require a guest account, or `.any` (the default) to allow any account type.
+///
+@property (nonatomic, assign) AEUserAccountType requiresUserAccountType API_AVAILABLE(macos(27.0), macCatalyst(27.0)) API_UNAVAILABLE(ios);
 
 /// The app-specific configuration for the app that invokes the assessment.
 ///
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAssessmentParticipantConfiguration.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAssessmentParticipantConfiguration.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAssessmentParticipantConfiguration.h	2026-04-18 23:20:33
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEAssessmentParticipantConfiguration.h	2026-05-23 04:39:41
@@ -13,6 +13,45 @@
 API_UNAVAILABLE(visionos)
 @interface AEAssessmentParticipantConfiguration : NSObject <NSCopying>
 
+/// Returns the set of allowed menu item titles for the given language
+/// identifier, or @c nil if no items have been configured for that
+/// identifier.
+///
+/// Menu item titles are matched against the participant application's
+/// localized menu items at the time the assessment session begins.
+/// The system resolves each language identifier to the best-matching
+/// localization the application bundle provides, so an exact locale
+/// match is not required.
+///
+/// @param languageIdentifier A BCP 47 language identifier
+///   (for example, @c en or @c zh-Hans ).
+///
+- (nullable NSSet<NSString *> *)allowedMenuItemsForLanguageIdentifier:(NSString *)languageIdentifier API_AVAILABLE(macCatalyst(27.0), macos(27.0)) API_UNAVAILABLE(ios) NS_REFINED_FOR_SWIFT;
+
+/// Sets the allowed menu item titles for the given language identifier.
+///
+/// Titles must match the participant application's localized menu item
+/// strings for the corresponding language.
+///
+/// If multiple language identifiers resolve to the same application
+/// localization, the system combines their sets of allowed menu items.
+///
+/// @param menuItems The set of menu item titles to allow, or @c nil to
+///   remove the entry for @c languageIdentifier.
+/// @param languageIdentifier A BCP 47 language identifier
+///   (for example, @c en or @c zh-Hans ).
+///
+- (void)setAllowedMenuItems:(nullable NSSet<NSString *> *)menuItems forLanguageIdentifier:(NSString *)languageIdentifier API_AVAILABLE(macCatalyst(27.0), macos(27.0)) API_UNAVAILABLE(ios) NS_REFINED_FOR_SWIFT;
+
+/// The set of language identifiers for which allowed menu items have
+/// been configured.
+///
+/// Contains only identifiers explicitly added via
+/// @c setAllowedMenuItems:forLanguageIdentifier: . Does not include
+/// identifiers inferred through localization resolution.
+///
+@property (copy, nonatomic, readonly) NSSet<NSString *> *allowedMenuItemLanguageIdentifiers API_AVAILABLE(macCatalyst(27.0), macos(27.0)) API_UNAVAILABLE(ios) NS_REFINED_FOR_SWIFT;
+
 @property (nonatomic, assign) BOOL allowsNetworkAccess API_AVAILABLE(ios(17.5), macCatalyst(15.0), macos(12.0));
 @property (nonatomic, assign, getter=isRequired) BOOL required API_AVAILABLE(ios(26.0), macCatalyst(26.0), macos(26.0)) API_UNAVAILABLE(visionos);
 
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEMenuBarItem.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEMenuBarItem.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEMenuBarItem.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEMenuBarItem.h	2026-05-23 04:39:41
@@ -0,0 +1,42 @@
+//
+//  AEMenuBarItem.h
+//  AutomaticAssessmentConfiguration
+//
+//  Copyright © 2026 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <AutomaticAssessmentConfiguration/AEVisibility.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE_BEGIN(macos(27.0), macCatalyst(27.0))
+API_UNAVAILABLE_BEGIN(ios)
+
+/* Represents a menu bar item that can be allowed during an assessment session.
+ *
+ * Use these constants to specify which menu bar items should remain visible when
+ * `allowsMenuBar` is enabled. You can allow system items (like Wi-Fi or Clock)
+ * or third-party menu extras by using their bundle identifier as the raw value.
+ */
+typedef NSString *AEMenuBarItem NS_TYPED_EXTENSIBLE_ENUM NS_SWIFT_NAME(AEMenuBarItem);
+
+/* The Battery system menu bar item */
+AE_VISIBLE AEMenuBarItem const AEMenuBarItemBattery;
+/* The Bluetooth system menu bar item */
+AE_VISIBLE AEMenuBarItem const AEMenuBarItemBluetooth;
+/* The Clock system menu bar item */
+AE_VISIBLE AEMenuBarItem const AEMenuBarItemClock;
+/* The Displays system menu bar item */
+AE_VISIBLE AEMenuBarItem const AEMenuBarItemDisplays;
+/* The Input Menu system menu bar item (keyboard layouts) */
+AE_VISIBLE AEMenuBarItem const AEMenuBarItemKeyboard;
+/* The Volume system menu bar item */
+AE_VISIBLE AEMenuBarItem const AEMenuBarItemVolume;
+/* The WiFi system menu bar item */
+AE_VISIBLE AEMenuBarItem const AEMenuBarItemWifi;
+
+API_UNAVAILABLE_END
+API_AVAILABLE_END
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEUserAccountType.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEUserAccountType.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEUserAccountType.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AEUserAccountType.h	2026-05-23 04:39:41
@@ -0,0 +1,24 @@
+//
+//  AEUserAccountType.h
+//  AutomaticAssessmentConfiguration
+//
+//  Copyright © 2026 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/// Specifies the type of account required for an assessment session.
+typedef NS_CLOSED_ENUM(NSInteger, AEUserAccountType) {
+    /// No specific account type is required.
+    AEUserAccountTypeAny = 0,
+    /// Requires a standard user account.
+    AEUserAccountTypeStandard = 1,
+    /// Requires a guest user account.
+    AEUserAccountTypeGuest = 2,
+} NS_SWIFT_NAME(AEUserAccountType)
+API_AVAILABLE(macos(27.0), macCatalyst(27.0))
+API_UNAVAILABLE(ios);
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AutomaticAssessmentConfiguration.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AutomaticAssessmentConfiguration.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AutomaticAssessmentConfiguration.h	2026-04-18 23:20:33
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AutomaticAssessmentConfiguration.framework/Headers/AutomaticAssessmentConfiguration.h	2026-05-23 04:39:40
@@ -10,5 +10,8 @@
 #import <AutomaticAssessmentConfiguration/AEAssessmentParticipantConfiguration.h>
 #import <AutomaticAssessmentConfiguration/AEAssessmentSession.h>
 #import <AutomaticAssessmentConfiguration/AEAssessmentSessionDelegate.h>
+#import <AutomaticAssessmentConfiguration/AEAppleMenuItem.h>
 #import <AutomaticAssessmentConfiguration/AEErrors.h>
+#import <AutomaticAssessmentConfiguration/AEMenuBarItem.h>
+#import <AutomaticAssessmentConfiguration/AEUserAccountType.h>
 #import <AutomaticAssessmentConfiguration/AEVisibility.h>

```