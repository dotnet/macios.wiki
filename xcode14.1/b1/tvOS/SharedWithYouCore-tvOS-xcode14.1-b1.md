#SharedWithYouCore.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOption.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOption.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOption.h	2022-08-06 03:27:41.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOption.h	2022-09-09 02:08:55.000000000 -0400
@@ -8,14 +8,14 @@
 NS_ASSUME_NONNULL_BEGIN
 /*!
      @class SWCollaborationOption
-     @abstract Represents a collaboration option which determines how the document should be shared
-     @discussion SWCollaborationOptions represents the different permissions the document can be shared with in the CSCollaborationOptionsView
+     @abstract A user-facing option for configuring a shareable collaborative item
+     @discussion SWCollaborationOptions represent the available settings (such as permissions) a user can configure on a collaborative item
  */
 API_AVAILABLE(ios(16.0), macos(13.0))
 SW_EXTERN @interface SWCollaborationOption : NSObject <NSCopying, NSSecureCoding>
 
 /*!
-    @abstract Localized string displayed as text to represent the option in the CSCollaborationOptionsView
+    @abstract A localized title string to be used when displaying the option
  */
 @property (nonatomic, copy) NSString *title;
 
@@ -25,34 +25,35 @@
 @property (nonatomic, copy, readonly) NSString *identifier;
 
 /*!
-    @abstract Localized string that describes the option in the CSCollaborationOptionsView
+    @abstract A localized subtitle string to be used when displaying the option
  */
 @property (nonatomic, copy) NSString *subtitle;
 
 /*!
-    @abstract A bool representing the currently selected/switched on option item. This property should only be manually set on the option for switches.
+    @abstract A flag that indicates whether the option is selected.
+    @discussion This property should only be set directly when the option represents an individual switch. Defaults to NO
  */
-@property (nonatomic, assign, getter=isSelected) BOOL selected; // defaults to NO
+@property (nonatomic, assign, getter=isSelected) BOOL selected;
 
 /*!
-    @abstract Array of option identifiers that must already be selected in order for the option to be interactable
+    @abstract An array of option identifiers that must already be selected in order to be interacted with
  */
 @property (nonatomic, copy) NSArray<NSString *> *requiredOptionsIdentifiers;
 
 /*!
-     @abstract Designated initializer to initialize a new collaboration option with the given title string and unique identifier
-     @param title localized string displayed as text to represent the option in the CSCollaborationOptionsView
+     @abstract Initializes a collaboration option object with a title and unique identifier
+     @param title A localized title string to be used when displaying the option
      @param identifier The unique identifier for the option
 */
 - (instancetype)initWithTitle:(NSString *)title identifier:(NSString *)identifier NS_DESIGNATED_INITIALIZER NS_SWIFT_UNAVAILABLE("Use SWCollaborationOption.init(title:identifier:subtitle:selected:requiredOptionsIdentifiers:) instead");
 
-- (nullable instancetype)initWithCoder:(NSCoder *)coder;
 - (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
 
 /*!
-     @abstract Creates a new collaboration option with the given title string and unique identifier
-     @param title localized string displayed as text to represent the option in the CSCollaborationOptionsView
-     @param identifier the unique identifier for the option
+     @abstract Initializes a collaboration option with a title and unique identifier
+     @param title A localized title string to be used when displaying the option
+     @param identifier The unique identifier for the option
 */
 + (SWCollaborationOption *)optionWithTitle:(NSString *)title identifier:(NSString *)identifier;
 
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOptionsGroup.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOptionsGroup.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOptionsGroup.h	2022-08-06 03:27:41.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOptionsGroup.h	2022-09-09 02:08:55.000000000 -0400
@@ -15,8 +15,8 @@
 
 /*!
      @class SWCollaborationOptionsGroup
-     @abstract represents a group of SWCollaborationOptions that should be grouped together and displayed in the same section in the CSCollaborationOptionsView
-     @discussion SWCollaborationOptionsGroups group together options which represent the ways which the document can be shared and indicates a section of CSCollaborationOptionsView. A SWCollaborationOptionsGroup with one option indicates a switch.
+     @abstract A group of SWCollaborationOptions that should be displayed and configured together
+     @discussion Use SWCollaborationOptionsGroup to represent a group of options used to configure a collaborative item. An SWCollaborationOptionsGroup with one option indicates a switch.
  */
 API_AVAILABLE(ios(16.0), macos(13.0))
 SW_EXTERN @interface SWCollaborationOptionsGroup : NSObject <NSCopying, NSSecureCoding>
@@ -26,36 +26,37 @@
  */
 @property (nonatomic, copy) NSString *title;
 /*!
-    @abstract Unique identifier
+    @abstract A unique identifier
  */
 @property (nonatomic, copy, readonly) NSString *identifier;
 
 /*!
-    @abstract Localized string to describe or provide additional information on the group of options
+    @abstract Localized string to describe or provide additional information about the group of options
  */
 @property (nonatomic, copy) NSString *footer;
 
 /*!
-    @abstract SWCollaborationOptions to be displayed in the section
+    @abstract SWCollaborationOptions to be displayed in the group
  */
 @property (nonatomic, copy) NSArray<SWCollaborationOption *> *options;
 
 
 /*!
-     @abstract Initializes group of options which will be displayed as one section in CSCollaborationOptionsView
-     @param identifier unique identifier for the SWCollaborationOptionGroup
+     @abstract Initializes a new option group
+     @param identifier unique identifier for the group
      @param options SWCollaborationOptions to display in the section
 */
 - (instancetype)initWithIdentifier:(NSString *)identifier options:(NSArray<SWCollaborationOption *> *)options NS_DESIGNATED_INITIALIZER;
 
 /*!
-     @abstract Creates group of options which will be displayed as one section in CSCollaborationOptionsView
-     @param identifier unique identifier for the SWCollaborationOptionGroup
-     @param options SWCollaborationOptions to display in the section
+     @abstract Initializes a new option group
+     @param identifier unique identifier for the group
+     @param options SWCollaborationOptions to display in the group
 */
 + (SWCollaborationOptionsGroup *)optionsGroupWithIdentifier:(NSString *)identifier options:(NSArray<SWCollaborationOption *> *)options;
 
 - (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
 
 @end
 
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOptionsPickerGroup.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOptionsPickerGroup.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOptionsPickerGroup.h	2022-08-06 03:27:42.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SharedWithYouCore.framework/Headers/SWCollaborationOptionsPickerGroup.h	2022-09-09 02:08:55.000000000 -0400
@@ -8,14 +8,14 @@
 
 /*!
      @class SWCollaborationOptionsPickerGroup
-     @abstract represents a group of SWCollaborationOptions that should be grouped together as a picker list from which one option in the list can be selected at a time
-     @discussion SWCollaborationOptionsPickerGroup is used as a picker view which allows the user to select only one of the SWCollaborationOptions at a time from each group.
+     @abstract Represents a group of SWCollaborationOptions that should be grouped together in a picker list, with mutually exclusive options.
+     @discussion SWCollaborationOptionsPickerGroup is displayed as a picker view. Only one option in the group can be selected by the user.
  */
 API_AVAILABLE(ios(16.0), macos(13.0))
 SW_EXTERN @interface SWCollaborationOptionsPickerGroup : SWCollaborationOptionsGroup
 
 /*!
-    @abstract The identifier of the selected option in the option group. Defaults to the first SWCollaboration option identifier.
+    @abstract The identifier of the selected option in the group. Defaults to the first SWCollaborationOption's identifier.
  */
 @property (nonatomic, strong, readwrite) NSString *selectedOptionIdentifier;
 

```