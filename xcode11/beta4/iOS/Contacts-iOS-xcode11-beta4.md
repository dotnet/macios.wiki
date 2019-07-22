#Contacts.framework
https://github.com/xamarin/xamarin-macios/pull/6563

``` diff
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNChangeHistoryFetchRequest.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNChangeHistoryFetchRequest.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNChangeHistoryFetchRequest.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNChangeHistoryFetchRequest.h	2019-07-12 11:20:04.000000000 -0400
@@ -29,7 +29,7 @@
  *              If nil, a @c CNChangeHistoryDropEverythingEvent will be returned, followed by an add event
  *              for every contact and group currently in the contacts database.
  */
-@property (nullable, copy, nonatomic) NSData * startingToken;
+@property (copy, nullable, nonatomic) NSData * startingToken;
 
 /*!
  * @abstract    Additional keys to include in the fetched contacts.
@@ -46,7 +46,7 @@
 /*!
  * @abstract    Returns contact changes as unified contacts.
  *
- * @discussion  If @c YES, returns unified contact history. Otherwise returns individual contact history.
+ * @discussion  If @c YES, returns unified contact history. Otherwise returns individual contact history. Default is @c YES.
  *
  * @note        A unified contact is the aggregation of properties from a set of linked individual contacts.
  *              If an individual contact is not linked then the unified contact is simply that individual contact.
@@ -56,12 +56,12 @@
 /*!
  * @abstract    To return mutable contacts and groups.
  *
- * @discussion  If @c YES returns mutable contacts and groups.
+ * @discussion  If @c YES returns mutable contacts and groups. Default is @c NO.
  */
 @property (nonatomic) BOOL mutableObjects;
 
 /*!
- * @abstract    Set to @c YES to also fetch group changes.
+ * @abstract    Set to @c YES to also fetch group changes. Default is @c NO.
  */
 @property (nonatomic) BOOL includeGroupChanges;
 
@@ -72,7 +72,7 @@
  *              from the results. Use this, in conjunction with @c CNSaveRequest.transactionAuthor,
  *              to suppress processing of changes you already know about.
  */
-@property (copy, nonatomic) NSArray<NSString *> * excludedTransactionAuthors;
+@property (copy, nullable, nonatomic) NSArray<NSString *> * excludedTransactionAuthors;
 
 @end
 
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNContact.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContact.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNContact.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContact.h	2019-07-12 11:20:05.000000000 -0400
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
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNContactFetchRequest.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFetchRequest.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNContactFetchRequest.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFetchRequest.h	2019-07-12 11:20:05.000000000 -0400
@@ -49,7 +49,7 @@
  *
  * @discussion If YES returns CNMutableContact objects, otherwise returns CNContact objects. Default is NO.
  */
-@property (NS_NONATOMIC_IOSONLY) BOOL mutableObjects API_AVAILABLE(macos(10.12), ios(10.0));
+@property (NS_NONATOMIC_IOSONLY) BOOL mutableObjects NS_AVAILABLE(10_12, 10_0);
 
 /*!
  * @abstract To return linked contacts as unified contacts.
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNContactFormatter.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFormatter.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNContactFormatter.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactFormatter.h	2019-07-11 10:40:14.000000000 -0400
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
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNContactRelation.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactRelation.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNContactRelation.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactRelation.h	2019-07-12 11:17:44.000000000 -0400
@@ -28,252 +28,256 @@
 
 
 // Contact relation labels
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAssistant                                                    API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationManager                                                      API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationColleauge                                                    API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationTeacher                                                      API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSibling                                                      API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerSibling                                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderSibling                                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSister                                                       API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerSister                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungestSister                                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderSister                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationEldestSister                                                 API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrother                                                      API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerBrother                                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungestBrother                                              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderBrother                                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationEldestBrother                                                API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFriend                                                       API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationMaleFriend                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFemaleFriend                                                 API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSpouse                                                       API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationWife                                                         API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationHusband                                                      API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationPartner                                                      API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationMalePartner                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFemalePartner                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGirlfriendOrBoyfriend                                        API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGirlfriend                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBoyfriend                                                    API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParent                                                       API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationMother                                                       API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFather                                                       API_AVAILABLE(macos(10.11), ios(9.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationChild                                                        API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughter                                                     API_AVAILABLE(macos(10.13), ios(11.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSon                                                          API_AVAILABLE(macos(10.13), ios(11.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandparent                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandmother                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandmotherMothersMother                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandmotherFathersMother                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandfather                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandfatherMothersFather                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandfatherFathersFather                                     API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandparent                                             API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandmother                                             API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandfather                                             API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandchild                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGranddaughter                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandson                                                     API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandchild                                              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGranddaughter                                           API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandson                                                API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentInLaw                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationMotherInLaw                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationMotherInLawWifesMother                                       API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationMotherInLawHusbandsMother                                    API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFatherInLaw                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFatherInLawWifesFather                                       API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFatherInLawHusbandsFather                                    API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCoParentInLaw                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCoMotherInLaw                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCoFatherInLaw                                                API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSiblingInLaw                                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerSiblingInLaw                                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderSiblingInLaw                                            API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLaw                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerSisterInLaw                                           API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderSisterInLaw                                             API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawSpousesSister                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawWifesSister                                       API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawHusbandsSister                                    API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawBrothersWife                                      API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawYoungerBrothersWife                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawElderBrothersWife                                 API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLaw                                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerBrotherInLaw                                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderBrotherInLaw                                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawSpousesBrother                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawHusbandsBrother                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawWifesBrother                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawSistersHusband                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawYoungerSistersHusband                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawElderSistersHusband                              API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawWifesBrothersWife                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawHusbandsBrothersWife                              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawWifesSistersHusband                              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawHusbandsSistersHusband                           API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCoSiblingInLaw                                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCoSisterInLaw                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCoBrotherInLaw                                               API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationChildInLaw                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughterInLaw                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSonInLaw                                                     API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousin                                                       API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousin                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousin                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationMaleCousin                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFemaleCousin                                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinParentsSiblingsChild                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinParentsSiblingsSon                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinParentsSiblingsSon                              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinParentsSiblingsSon                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinParentsSiblingsDaughter                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinParentsSiblingsDaughter                         API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinParentsSiblingsDaughter                           API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinMothersSistersDaughter                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersSistersDaughter                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersSistersDaughter                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinMothersSistersSon                                      API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersSistersSon                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersSistersSon                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinMothersBrothersDaughter                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersBrothersDaughter                         API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersBrothersDaughter                           API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinMothersBrothersSon                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersBrothersSon                              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersBrothersSon                                API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinFathersSistersDaughter                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinFathersSistersDaughter                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinFathersSistersDaughter                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinFathersSistersSon                                      API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinFathersSistersSon                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinFathersSistersSon                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinFathersBrothersDaughter                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinFathersBrothersDaughter                         API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinFathersBrothersDaughter                           API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinFathersBrothersSon                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinFathersBrothersSon                              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinFathersBrothersSon                                API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinGrandparentsSiblingsChild                              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinGrandparentsSiblingsDaughter                           API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinGrandparentsSiblingsSon                                API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersSiblingsSonOrFathersSistersSon           API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersSiblingsSonOrFathersSistersSon             API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersSiblingsDaughterOrFathersSistersDaughter API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersSiblingsDaughterOrFathersSistersDaughter   API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSibling                                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsYoungerSibling                                        API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsElderSibling                                          API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingMothersSibling                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingMothersYoungerSibling                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingMothersElderSibling                            API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingFathersSibling                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingFathersYoungerSibling                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingFathersElderSibling                            API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAunt                                                         API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntParentsSister                                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntParentsYoungerSister                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntParentsElderSister                                       API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersSister                                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersYoungerSister                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersElderSister                                       API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersBrothersWife                                      API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersYoungerBrothersWife                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersElderBrothersWife                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntMothersSister                                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntMothersYoungerSister                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntMothersElderSister                                       API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntMothersBrothersWife                                      API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandaunt                                                    API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncle                                                        API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleParentsBrother                                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleParentsYoungerBrother                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleParentsElderBrother                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleMothersBrother                                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleMothersYoungerBrother                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleMothersElderBrother                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleMothersSistersHusband                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersBrother                                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersYoungerBrother                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersElderBrother                                     API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersSistersHusband                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersYoungerSistersHusband                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersElderSistersHusband                              API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGranduncle                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSiblingsChild                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNiece                                                        API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceSistersDaughter                                         API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceBrothersDaughter                                        API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceSistersDaughterOrWifesSiblingsDaughter                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceBrothersDaughterOrHusbandsSiblingsDaughter              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNephew                                                       API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewSistersSon                                             API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewBrothersSon                                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewBrothersSonOrHusbandsSiblingsSon                       API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewSistersSonOrWifesSiblingsSon                           API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandniece                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnieceSistersGranddaughter                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnieceBrothersGranddaughter                              API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnephew                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnephewSistersGrandson                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnephewBrothersGrandson                                  API_AVAILABLE(macos(10.15), ios(13.0));
-
-CONTACTS_EXTERN NSString * const CNLabelContactRelationStepparent                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationStepfather                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationStepmother                                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationStepchild                                                    API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationStepson                                                      API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationStepdaughter                                                 API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationStepbrother                                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationStepsister                                                   API_AVAILABLE(macos(10.15), ios(13.0));
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAssistant                                                    NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationManager                                                      NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationColleauge                                                    NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationTeacher                                                      NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSibling                                                      NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerSibling                                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderSibling                                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSister                                                       NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerSister                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungestSister                                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderSister                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationEldestSister                                                 NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrother                                                      NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerBrother                                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungestBrother                                              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderBrother                                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationEldestBrother                                                NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFriend                                                       NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationMaleFriend                                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFemaleFriend                                                 NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSpouse                                                       NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationWife                                                         NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationHusband                                                      NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationPartner                                                      NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationMalePartner                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFemalePartner                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGirlfriendOrBoyfriend                                        NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGirlfriend                                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBoyfriend                                                    NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParent                                                       NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationMother                                                       NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFather                                                       NS_AVAILABLE(10_11, 9_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationChild                                                        NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughter                                                     NS_AVAILABLE(10_13, 11_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSon                                                          NS_AVAILABLE(10_13, 11_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandparent                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandmother                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandmotherMothersMother                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandmotherFathersMother                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandfather                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandfatherMothersFather                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandfatherFathersFather                                     NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandparent                                             NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandmother                                             NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandfather                                             NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandchild                                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGranddaughter                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGranddaughterDaughtersDaughter                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGranddaughterSonsDaughter                                    NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandson                                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandsonDaughtersSon                                         NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandsonSonsSon                                              NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandchild                                              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGranddaughter                                           NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandson                                                NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentInLaw                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationMotherInLaw                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationMotherInLawWifesMother                                       NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationMotherInLawHusbandsMother                                    NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFatherInLaw                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFatherInLawWifesFather                                       NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFatherInLawHusbandsFather                                    NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCoParentInLaw                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCoMotherInLaw                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCoFatherInLaw                                                NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSiblingInLaw                                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerSiblingInLaw                                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderSiblingInLaw                                            NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLaw                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerSisterInLaw                                           NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderSisterInLaw                                             NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawSpousesSister                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawWifesSister                                       NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawHusbandsSister                                    NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawBrothersWife                                      NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawYoungerBrothersWife                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawElderBrothersWife                                 NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLaw                                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerBrotherInLaw                                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderBrotherInLaw                                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawSpousesBrother                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawHusbandsBrother                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawWifesBrother                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawSistersHusband                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawYoungerSistersHusband                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawElderSistersHusband                              NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawWifesBrothersWife                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSisterInLawHusbandsBrothersWife                              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawWifesSistersHusband                              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationBrotherInLawHusbandsSistersHusband                           NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCoSiblingInLaw                                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCoSisterInLaw                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCoBrotherInLaw                                               NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationChildInLaw                                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughterInLaw                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSonInLaw                                                     NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousin                                                       NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousin                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousin                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationMaleCousin                                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFemaleCousin                                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinParentsSiblingsChild                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinParentsSiblingsSon                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinParentsSiblingsSon                              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinParentsSiblingsSon                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinParentsSiblingsDaughter                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinParentsSiblingsDaughter                         NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinParentsSiblingsDaughter                           NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinMothersSistersDaughter                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersSistersDaughter                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersSistersDaughter                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinMothersSistersSon                                      NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersSistersSon                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersSistersSon                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinMothersBrothersDaughter                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersBrothersDaughter                         NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersBrothersDaughter                           NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinMothersBrothersSon                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersBrothersSon                              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersBrothersSon                                NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinFathersSistersDaughter                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinFathersSistersDaughter                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinFathersSistersDaughter                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinFathersSistersSon                                      NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinFathersSistersSon                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinFathersSistersSon                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinFathersBrothersDaughter                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinFathersBrothersDaughter                         NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinFathersBrothersDaughter                           NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinFathersBrothersSon                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinFathersBrothersSon                              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinFathersBrothersSon                                NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinGrandparentsSiblingsChild                              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinGrandparentsSiblingsDaughter                           NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinGrandparentsSiblingsSon                                NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersSiblingsSonOrFathersSistersSon           NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersSiblingsSonOrFathersSistersSon             NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationYoungerCousinMothersSiblingsDaughterOrFathersSistersDaughter NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationElderCousinMothersSiblingsDaughterOrFathersSistersDaughter   NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSibling                                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsYoungerSibling                                        NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsElderSibling                                          NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingMothersSibling                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingMothersYoungerSibling                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingMothersElderSibling                            NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingFathersSibling                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingFathersYoungerSibling                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationParentsSiblingFathersElderSibling                            NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAunt                                                         NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntParentsSister                                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntParentsYoungerSister                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntParentsElderSister                                       NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersSister                                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersYoungerSister                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersElderSister                                       NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersBrothersWife                                      NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersYoungerBrothersWife                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntFathersElderBrothersWife                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntMothersSister                                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntMothersYoungerSister                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntMothersElderSister                                       NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationAuntMothersBrothersWife                                      NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandaunt                                                    NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncle                                                        NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleParentsBrother                                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleParentsYoungerBrother                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleParentsElderBrother                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleMothersBrother                                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleMothersYoungerBrother                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleMothersElderBrother                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleMothersSistersHusband                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersBrother                                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersYoungerBrother                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersElderBrother                                     NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersSistersHusband                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersYoungerSistersHusband                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationUncleFathersElderSistersHusband                              NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGranduncle                                                   NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSiblingsChild                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNiece                                                        NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceSistersDaughter                                         NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceBrothersDaughter                                        NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceSistersDaughterOrWifesSiblingsDaughter                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceBrothersDaughterOrHusbandsSiblingsDaughter              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNephew                                                       NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewSistersSon                                             NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewBrothersSon                                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewBrothersSonOrHusbandsSiblingsSon                       NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewSistersSonOrWifesSiblingsSon                           NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandniece                                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnieceSistersGranddaughter                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnieceBrothersGranddaughter                              NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnephew                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnephewSistersGrandson                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandnephewBrothersGrandson                                  NS_AVAILABLE(10_15, 13_0);
+
+CONTACTS_EXTERN NSString * const CNLabelContactRelationStepparent                                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationStepfather                                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationStepmother                                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationStepchild                                                    NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationStepson                                                      NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationStepdaughter                                                 NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationStepbrother                                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationStepsister                                                   NS_AVAILABLE(10_15, 13_0);
 
 // Additional international labels consisting of conjunctions of English terms:
-CONTACTS_EXTERN NSString * const CNLabelContactRelationMotherInLawOrStepmother                                      API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationFatherInLawOrStepfather                                      API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughterInLawOrStepdaughter                                  API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSonInLawOrStepson                                            API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinOrSiblingsChild                                        API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceOrCousin                                                API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewOrCousin                                               API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandchildOrSiblingsChild                                    API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandchildOrSiblingsGrandchild                          API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughterInLawOrSisterInLaw                                   API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelContactRelationSonInLawOrBrotherInLaw                                       API_AVAILABLE(macos(10.15), ios(13.0));
+CONTACTS_EXTERN NSString * const CNLabelContactRelationMotherInLawOrStepmother                                      NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationFatherInLawOrStepfather                                      NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughterInLawOrStepdaughter                                  NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSonInLawOrStepson                                            NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationCousinOrSiblingsChild                                        NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceOrCousin                                                NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewOrCousin                                               NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandchildOrSiblingsChild                                    NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandchildOrSiblingsGrandchild                          NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughterInLawOrSisterInLaw                                   NS_AVAILABLE(10_15, 13_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationSonInLawOrBrotherInLaw                                       NS_AVAILABLE(10_15, 13_0);
 
 
 
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNContactStore.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactStore.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNContactStore.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactStore.h	2019-07-12 11:20:04.000000000 -0400
@@ -27,7 +27,7 @@
 {
     /*! The user's contacts. */
     CNEntityTypeContacts
-}  API_AVAILABLE(macos(10.11), ios(9.0));
+}  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*!
  * @abstract The authorization the user has given the application to access an entity type.
@@ -43,7 +43,7 @@
     CNAuthorizationStatusDenied,
     /*! The application is authorized to access contact data. */
     CNAuthorizationStatusAuthorized
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 
 /*!
@@ -142,7 +142,7 @@
  *
  * @return      An enumerator of the records matching the result, or @c nil if there was an error.
  */
-- (nullable CNFetchResult<NSEnumerator<CNContact *> *> *)enumeratorForContactFetchRequest:(CNContactFetchRequest *)request error:(NSError **)error API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0)) NS_SWIFT_UNAVAILABLE("Use iterator(for:) instead");
+- (nullable CNFetchResult<NSEnumerator<CNContact *> *> *)enumeratorForContactFetchRequest:(CNContactFetchRequest *)request error:(NSError **)error API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0)) NS_SWIFT_UNAVAILABLE("");
 
 /*!
  * @abstract    Enumerate a change history fetch request.
@@ -160,7 +160,7 @@
  *
  * @return      An enumerator of the events matching the result, or @c nil if there was an error.
  */
-- (nullable CNFetchResult<NSEnumerator<CNChangeHistoryEvent *> *> *)enumeratorForChangeHistoryFetchRequest:(CNChangeHistoryFetchRequest *)request error:(NSError **)error API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0)) NS_SWIFT_UNAVAILABLE("Use iterator(for:) instead");
+- (nullable CNFetchResult<NSEnumerator<CNChangeHistoryEvent *> *> *)enumeratorForChangeHistoryFetchRequest:(CNChangeHistoryFetchRequest *)request error:(NSError **)error API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0)) NS_SWIFT_UNAVAILABLE("");
 
 
 /*!
@@ -235,6 +235,6 @@
 /*!
  * @abstract Notification posted when changes occur in another CNContactStore.
  */
-CONTACTS_EXTERN NSString * const CNContactStoreDidChangeNotification API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNContactStoreDidChangeNotification NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNContainer.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContainer.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNContainer.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContainer.h	2019-07-12 11:20:05.000000000 -0400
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
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNError.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNError.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h	2019-07-12 11:20:04.000000000 -0400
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
     CNErrorCodeUnauthorizedKeys API_AVAILABLE(macos(10.14), ios(13.0), watchos(6.0)) = 102,
     CNErrorCodeFeatureDisabledByUser API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0)) = 103,
 
@@ -44,19 +44,19 @@
     CNErrorCodeChangeHistoryExpired = 603,
     CNErrorCodeChangeHistoryInvalidAnchor = 604,
     
-    CNErrorCodeVCardMalformed API_AVAILABLE(macos(10.13), ios(11.0)) = 700,
-    CNErrorCodeVCardSummarizationError API_AVAILABLE(macos(10.14), ios(12.0)) = 701,
+    CNErrorCodeVCardMalformed NS_ENUM_AVAILABLE(10_13, 11_0) = 700,
+    CNErrorCodeVCardSummarizationError NS_ENUM_AVAILABLE(10_14, 12_0) = 701,
     
-}  API_AVAILABLE(macos(10.11), ios(9.0));
+}  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*! When available an array of one or more CNContact, CNGroup, CNContainer, CNSaveRequest, or CNFetchRequest objects for which the error code applies. */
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
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNGroup.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNGroup.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNGroup.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNGroup.h	2019-07-12 11:20:05.000000000 -0400
@@ -28,7 +28,7 @@
 
 
 // Properties that are always fetched. Can be used with key value coding and observing.
-CONTACTS_EXTERN NSString * const CNGroupIdentifierKey	API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNGroupNameKey			API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNGroupIdentifierKey	NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNGroupNameKey			NS_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNInstantMessageAddress.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNInstantMessageAddress.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNInstantMessageAddress.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNInstantMessageAddress.h	2019-07-12 11:20:04.000000000 -0400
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
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNLabeledValue.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNLabeledValue.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNLabeledValue.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNLabeledValue.h	2019-07-12 11:20:04.000000000 -0400
@@ -52,18 +52,18 @@
 
 
 // Generic labels
-CONTACTS_EXTERN NSString * const CNLabelHome                             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelWork                             API_AVAILABLE(macos(10.11), ios(9.0));
-CONTACTS_EXTERN NSString * const CNLabelSchool                           API_AVAILABLE(macos(10.15), ios(13.0));
-CONTACTS_EXTERN NSString * const CNLabelOther                            API_AVAILABLE(macos(10.11), ios(9.0));
+CONTACTS_EXTERN NSString * const CNLabelHome                             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelWork                             NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNLabelSchool                           NS_AVAILABLE(10_15, 13_0);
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
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNMutablePostalAddress.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNMutablePostalAddress.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNMutablePostalAddress.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNMutablePostalAddress.h	2019-07-12 11:20:04.000000000 -0400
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
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNPhoneNumber.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNPhoneNumber.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h	2019-07-12 11:20:04.000000000 -0400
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
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNPostalAddress.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNPostalAddress.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h	2019-07-12 11:20:04.000000000 -0400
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
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNPostalAddressFormatter.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddressFormatter.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNPostalAddressFormatter.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddressFormatter.h	2019-07-12 11:20:05.000000000 -0400
@@ -20,7 +20,7 @@
 {
     /*! Combine the postal address components into a multi-line mailing address. */
     CNPostalAddressFormatterStyleMailingAddress,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 
 /*!
diff -ruN /tmp/17156-27388/Contacts.framework/Headers/CNSocialProfile.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNSocialProfile.h
--- /tmp/17156-27388/Contacts.framework/Headers/CNSocialProfile.h	2019-07-17 15:20:36.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNSocialProfile.h	2019-07-12 11:20:04.000000000 -0400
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