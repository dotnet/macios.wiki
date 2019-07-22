#Contacts.framework

``` diff
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNContact.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContact.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNContact.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContact.h	2019-07-11 10:28:11.000000000 -0500
@@ -20,7 +20,7 @@
 {
     CNContactTypePerson,
     CNContactTypeOrganization,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*!
  * @abstract Sort order for contacts.
@@ -33,7 +33,7 @@
     CNContactSortOrderUserDefault,
     CNContactSortOrderGivenName,
     CNContactSortOrderFamilyName,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*! This protocol is reserved for Contacts framework usage. */
 @protocol CNKeyDescriptor <NSObject, NSSecureCoding, NSCopying>
@@ -74,13 +74,13 @@
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *phoneticGivenName;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *phoneticMiddleName;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *phoneticFamilyName;
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *phoneticOrganizationName API_AVAILABLE(macos(10.12), ios(10.0));
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *phoneticOrganizationName NS_AVAILABLE(10_12, 10_0);
 
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *note;
 
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSData *imageData;
 @property (readonly, copy, nullable, NS_NONATOMIC_IOSONLY) NSData *thumbnailImageData;
-@property (readonly, NS_NONATOMIC_IOSONLY) BOOL imageDataAvailable API_AVAILABLE(macos(10.12), ios(9.0));
+@property (readonly, NS_NONATOMIC_IOSONLY) BOOL imageDataAvailable NS_AVAILABLE(10_12, 9_0);
 
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSArray<CNLabeledValue<CNPhoneNumber*>*>             *phoneNumbers;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSArray<CNLabeledValue<NSString*>*>                  *emailAddresses;
@@ -133,37 +133,37 @@
 CONTACTS_EXTERN NSString * const CNContactPropertyNotFetchedExceptionName;
 
 // Properties that are always fetched. Can be used with key value coding and observing.
-CONTACTS_EXTERN NSString * const CNContactIdentifierKey                      API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNContactIdentifierKey                      NS_AVAILABLE(10_11, 9_0);
 
 // Optional properties that can be fetched. Can be used with key value coding and observing.
-CONTACTS_EXTERN NSString * const CNContactNamePrefixKey                      API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactGivenNameKey                       API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactMiddleNameKey                      API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactFamilyNameKey                      API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactPreviousFamilyNameKey              API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactNameSuffixKey                      API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactNicknameKey                        API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactOrganizationNameKey                API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactDepartmentNameKey                  API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactJobTitleKey                        API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactPhoneticGivenNameKey               API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactPhoneticMiddleNameKey              API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactPhoneticFamilyNameKey              API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactPhoneticOrganizationNameKey        API_AVAILABLE(macos(10.12), ios(10.0));
-CONTACTS_EXTERN NSString * const CNContactBirthdayKey                        API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactNonGregorianBirthdayKey            API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactNoteKey                            API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactImageDataKey                       API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactThumbnailImageDataKey              API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactImageDataAvailableKey              API_AVAILABLE(macos(10.12), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactTypeKey                            API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactPhoneNumbersKey                    API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactEmailAddressesKey                  API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactPostalAddressesKey                 API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactDatesKey                           API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactUrlAddressesKey                    API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactRelationsKey                       API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactSocialProfilesKey                  API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContactInstantMessageAddressesKey         API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNContactNamePrefixKey                      NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactGivenNameKey                       NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactMiddleNameKey                      NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactFamilyNameKey                      NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactPreviousFamilyNameKey              NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactNameSuffixKey                      NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactNicknameKey                        NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactOrganizationNameKey                NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactDepartmentNameKey                  NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactJobTitleKey                        NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactPhoneticGivenNameKey               NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactPhoneticMiddleNameKey              NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactPhoneticFamilyNameKey              NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactPhoneticOrganizationNameKey        NS_AVAILABLE(10_12, 10_0);
+CONTACTS_EXTERN NSString * const CNContactBirthdayKey                        NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactNonGregorianBirthdayKey            NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactNoteKey                            NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactImageDataKey                       NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactThumbnailImageDataKey              NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactImageDataAvailableKey              NS_AVAILABLE(10_12, 9_0);
+CONTACTS_EXTERN NSString * const CNContactTypeKey                            NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactPhoneNumbersKey                    NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactEmailAddressesKey                  NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactPostalAddressesKey                 NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactDatesKey                           NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactUrlAddressesKey                    NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactRelationsKey                       NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactSocialProfilesKey                  NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContactInstantMessageAddressesKey         NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNContactFetchRequest.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFetchRequest.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNContactFetchRequest.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFetchRequest.h	2019-07-11 10:28:11.000000000 -0500
@@ -48,7 +48,7 @@
  *
  * @discussion If YES returns CNMutableContact objects, otherwise returns CNContact objects. Default is NO.
  */
-@property (NS_NONATOMIC_IOSONLY) BOOL mutableObjects API_AVAILABLE(macos(10.12), ios(10.0));
+@property (NS_NONATOMIC_IOSONLY) BOOL mutableObjects NS_AVAILABLE(10_12, 10_0);
 
 /*!
  * @abstract To return linked contacts as unified contacts.
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNContactFormatter.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFormatter.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNContactFormatter.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFormatter.h	2019-07-11 10:28:51.000000000 -0500
@@ -20,7 +20,7 @@
     CNContactFormatterStyleFullName,
     /*! Combine the contact phonetic name components into a displayable phonetic full name.*/
     CNContactFormatterStylePhoneticFullName,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*!
  * @abstract The formatting order of the contact name components.
@@ -30,7 +30,7 @@
     CNContactDisplayNameOrderUserDefault,
     CNContactDisplayNameOrderGivenNameFirst,
     CNContactDisplayNameOrderFamilyNameFirst,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 
 /*!
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNContactRelation.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactRelation.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNContactRelation.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactRelation.h	2019-07-11 10:28:11.000000000 -0500
@@ -28,18 +28,18 @@
 
 
 // Contact relation labels
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFather             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationMother             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParent             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrother            API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSister             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSon                API_AVAILABLE(macos(10.13), ios(11.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughter           API_AVAILABLE(macos(10.13), ios(11.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationChild              API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFriend             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSpouse             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationPartner            API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAssistant          API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationManager            API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFather             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationMother             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParent             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrother            NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSister             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSon                NS_AVAILABLE(10_13, 11_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughter           NS_AVAILABLE(10_13, 11_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationChild              NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFriend             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSpouse             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationPartner            NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAssistant          NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationManager            NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNContactStore.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactStore.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNContactStore.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactStore.h	2019-07-08 17:04:54.000000000 -0500
@@ -20,7 +20,7 @@
 {
     /*! The user's contacts. */
     CNEntityTypeContacts
-}  API_AVAILABLE(macos(10.11), ios(9.0));
+}  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*!
  * @abstract The authorization the user has given the application to access an entity type.
@@ -36,7 +36,7 @@
     CNAuthorizationStatusDenied,
     /*! The application is authorized to access contact data. */
     CNAuthorizationStatusAuthorized
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 
 /*!
@@ -184,6 +184,6 @@
 /*!
  * @abstract Notification posted when changes occur in another CNContactStore.
  */
-CONTACTS_EXTERN NSString * const CNContactStoreDidChangeNotification API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNContactStoreDidChangeNotification NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNContainer.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContainer.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNContainer.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContainer.h	2019-07-11 10:28:11.000000000 -0500
@@ -16,7 +16,7 @@
     CNContainerTypeLocal,
     CNContainerTypeExchange,
     CNContainerTypeCardDAV
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 
 /*!
@@ -37,8 +37,8 @@
 
 
 // Properties that are always fetched. Can be used with key value coding and observing.
-CONTACTS_EXTERN NSString * const CNContainerIdentifierKey	API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContainerNameKey			API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNContainerTypeKey			API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNContainerIdentifierKey	NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContainerNameKey			NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNContainerTypeKey			NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNError.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNError.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h	2019-07-11 10:28:12.000000000 -0500
@@ -8,7 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <Contacts/ContactsDefines.h>
 
-CONTACTS_EXTERN NSString * const CNErrorDomain API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNErrorDomain NS_AVAILABLE(10_11, 9_0);
 
 typedef NS_ENUM(NSInteger, CNErrorCode)
 {
@@ -16,7 +16,7 @@
     CNErrorCodeDataAccessError = 2,
     
     CNErrorCodeAuthorizationDenied = 100,
-    CNErrorCodeNoAccessableWritableContainers API_AVAILABLE(macos(10.13_3), ios(11.3)) = 101,
+    CNErrorCodeNoAccessableWritableContainers NS_ENUM_AVAILABLE(10_13_3, 11_3) = 101,
 
     CNErrorCodeRecordDoesNotExist = 200,
     CNErrorCodeInsertedRecordAlreadyExists = 201,
@@ -36,19 +36,19 @@
     CNErrorCodeClientIdentifierInvalid = 600,
     CNErrorCodeClientIdentifierDoesNotExist = 601,
     
-    CNErrorCodeVCardMalformed API_AVAILABLE(macos(10.13), ios(11.0)) = 700,
-    CNErrorCodeVCardSummarizationError API_AVAILABLE(macos(10.14), ios(12.0)) = 701,
+    CNErrorCodeVCardMalformed NS_ENUM_AVAILABLE(10_13, 11_0) = 700,
+    CNErrorCodeVCardSummarizationError NS_ENUM_AVAILABLE(10_14, 12_0) = 701,
     
-}  API_AVAILABLE(macos(10.11), ios(9.0));
+}  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*! When available an array of one or more CNContact, CNGroup or CNContainer objects for which the error code applies. */
-CONTACTS_EXTERN NSString * const CNErrorUserInfoAffectedRecordsKey API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNErrorUserInfoAffectedRecordsKey NS_AVAILABLE(10_11, 9_0);
 
 /*! When available an array of one or more NSString objects for which the error code applies. */
-CONTACTS_EXTERN NSString * const CNErrorUserInfoAffectedRecordIdentifiersKey API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNErrorUserInfoAffectedRecordIdentifiersKey NS_AVAILABLE(10_11, 9_0);
 
 /*! An array of NSErrors for CNErrorCodeValidationMultipleErrors. */
-CONTACTS_EXTERN NSString * const CNErrorUserInfoValidationErrorsKey API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNErrorUserInfoValidationErrorsKey NS_AVAILABLE(10_11, 9_0);
 
 /*! An array of key paths associated with a given error. For validation errors this will contain key paths to specific object properties. */
-CONTACTS_EXTERN NSString * const CNErrorUserInfoKeyPathsKey API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNErrorUserInfoKeyPathsKey NS_AVAILABLE(10_11, 9_0);
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNGroup.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNGroup.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNGroup.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNGroup.h	2019-07-11 10:28:12.000000000 -0500
@@ -28,7 +28,7 @@
 
 
 // Properties that are always fetched. Can be used with key value coding and observing.
-CONTACTS_EXTERN NSString * const CNGroupIdentifierKey	API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNGroupNameKey			API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNGroupIdentifierKey	NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNGroupNameKey			NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNInstantMessageAddress.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNInstantMessageAddress.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNInstantMessageAddress.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNInstantMessageAddress.h	2019-07-11 10:28:12.000000000 -0500
@@ -34,19 +34,19 @@
 
 
 // Properties that are always fetched. Can be used with key value coding and observing.
-CONTACTS_EXTERN NSString * const CNInstantMessageAddressUsernameKey          API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageAddressServiceKey           API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNInstantMessageAddressUsernameKey          NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageAddressServiceKey           NS_AVAILABLE(10_11, 9_0);
 
 // Instant message services.
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceAIM                  API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceFacebook             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceGaduGadu             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceGoogleTalk           API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceICQ                  API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceJabber               API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceMSN                  API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceQQ                   API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceSkype                API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNInstantMessageServiceYahoo                API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceAIM                  NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceFacebook             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceGaduGadu             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceGoogleTalk           NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceICQ                  NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceJabber               NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceMSN                  NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceQQ                   NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceSkype                NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNInstantMessageServiceYahoo                NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNLabeledValue.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNLabeledValue.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNLabeledValue.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNLabeledValue.h	2019-07-11 10:28:12.000000000 -0500
@@ -52,17 +52,17 @@
 
 
 // Generic labels
-CONTACTS_EXTERN NSString * const CNLabelHome                             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelWork                             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelOther                            API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNLabelHome                             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelWork                             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelOther                            NS_AVAILABLE(10_11, 9_0);
 
 // Additional email labels
-CONTACTS_EXTERN NSString * const CNLabelEmailiCloud                      API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNLabelEmailiCloud                      NS_AVAILABLE(10_11, 9_0);
 
 // URL address labels
-CONTACTS_EXTERN NSString * const CNLabelURLAddressHomePage               API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNLabelURLAddressHomePage               NS_AVAILABLE(10_11, 9_0);
 
 // Date labels
-CONTACTS_EXTERN NSString * const CNLabelDateAnniversary                  API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNLabelDateAnniversary                  NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNMutablePostalAddress.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNMutablePostalAddress.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNMutablePostalAddress.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNMutablePostalAddress.h	2019-07-11 10:28:12.000000000 -0500
@@ -22,9 +22,9 @@
 
 /*! multi-street address is delimited with carriage returns “\n” */
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *street;
-@property (copy, NS_NONATOMIC_IOSONLY) NSString *subLocality            API_AVAILABLE(macos(10.12_4), ios(10.3));
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *subLocality            NS_AVAILABLE(10_12_4, 10_3);
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *city;
-@property (copy, NS_NONATOMIC_IOSONLY) NSString *subAdministrativeArea  API_AVAILABLE(macos(10.12_4), ios(10.3));
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *subAdministrativeArea  NS_AVAILABLE(10_12_4, 10_3);
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *state;
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *postalCode;
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *country;
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNPhoneNumber.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNPhoneNumber.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h	2019-07-11 10:28:12.000000000 -0500
@@ -32,12 +32,12 @@
 
 
 // Phone number labels
-CONTACTS_EXTERN NSString * const CNLabelPhoneNumberiPhone                API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelPhoneNumberMobile                API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelPhoneNumberMain                  API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelPhoneNumberHomeFax               API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelPhoneNumberWorkFax               API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelPhoneNumberOtherFax              API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelPhoneNumberPager                 API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNLabelPhoneNumberiPhone                NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelPhoneNumberMobile                NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelPhoneNumberMain                  NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelPhoneNumberHomeFax               NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelPhoneNumberWorkFax               NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelPhoneNumberOtherFax              NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelPhoneNumberPager                 NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNPostalAddress.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNPostalAddress.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h	2019-07-11 10:28:12.000000000 -0500
@@ -21,9 +21,9 @@
 
 /*! multi-street address is delimited with carriage returns “\n” */
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *street;
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *subLocality              API_AVAILABLE(macos(10.12_4), ios(10.3));
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *subLocality              NS_AVAILABLE(10_12_4, 10_3);
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *city;
-@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *subAdministrativeArea    API_AVAILABLE(macos(10.12_4), ios(10.3));
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *subAdministrativeArea    NS_AVAILABLE(10_12_4, 10_3);
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *state;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *postalCode;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *country;
@@ -36,14 +36,14 @@
 
 
 // Properties that are always fetched. Can be used with key value coding and observing.
-CONTACTS_EXTERN NSString * const CNPostalAddressStreetKey                            API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNPostalAddressSubLocalityKey                       API_AVAILABLE(macos(10.12_4), ios(10.3));
-CONTACTS_EXTERN NSString * const CNPostalAddressCityKey                              API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNPostalAddressSubAdministrativeAreaKey             API_AVAILABLE(macos(10.12_4), ios(10.3));
-CONTACTS_EXTERN NSString * const CNPostalAddressStateKey                             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNPostalAddressPostalCodeKey                        API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNPostalAddressCountryKey                           API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNPostalAddressISOCountryCodeKey                    API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNPostalAddressStreetKey                            NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNPostalAddressSubLocalityKey                       NS_AVAILABLE(10_12_4, 10_3);
+CONTACTS_EXTERN NSString * const CNPostalAddressCityKey                              NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNPostalAddressSubAdministrativeAreaKey             NS_AVAILABLE(10_12_4, 10_3);
+CONTACTS_EXTERN NSString * const CNPostalAddressStateKey                             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNPostalAddressPostalCodeKey                        NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNPostalAddressCountryKey                           NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNPostalAddressISOCountryCodeKey                    NS_AVAILABLE(10_11, 9_0);
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNPostalAddressFormatter.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddressFormatter.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNPostalAddressFormatter.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddressFormatter.h	2019-07-11 10:28:12.000000000 -0500
@@ -20,7 +20,7 @@
 {
     /*! Combine the postal address components into a multi-line mailing address. */
     CNPostalAddressFormatterStyleMailingAddress,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 
 /*!
diff -ruN /tmp/26336-25243/Contacts.framework/Headers/CNSocialProfile.h /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNSocialProfile.h
--- /tmp/26336-25243/Contacts.framework/Headers/CNSocialProfile.h	2019-07-22 14:16:26.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNSocialProfile.h	2019-07-11 10:28:12.000000000 -0500
@@ -36,20 +36,20 @@
 
 
 // Properties that are always fetched. Can be used with key value coding and observing.
-CONTACTS_EXTERN NSString * const CNSocialProfileURLStringKey                     API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileUsernameKey                      API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileUserIdentifierKey                API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceKey                       API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNSocialProfileURLStringKey                     NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileUsernameKey                      NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileUserIdentifierKey                NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceKey                       NS_AVAILABLE(10_11, 9_0);
 
 // Social profile services.
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceFacebook                  API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceFlickr                    API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceLinkedIn                  API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceMySpace                   API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceSinaWeibo                 API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceTencentWeibo              API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceTwitter                   API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceYelp                      API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNSocialProfileServiceGameCenter                API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceFacebook                  NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceFlickr                    NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceLinkedIn                  NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceMySpace                   NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceSinaWeibo                 NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceTencentWeibo              NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceTwitter                   NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceYelp                      NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNSocialProfileServiceGameCenter                NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END

```