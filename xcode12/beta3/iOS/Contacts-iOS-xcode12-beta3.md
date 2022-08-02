#Contacts.framework
https://github.com/xamarin/xamarin-macios/pull/9275

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactRelation.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactRelation.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactRelation.h	2020-07-06 00:32:47.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactRelation.h	2020-07-17 06:24:13.000000000 -0400
@@ -276,8 +276,8 @@
 CONTACTS_EXTERN NSString * const CNLabelContactRelationNieceOrCousin                                                NS_AVAILABLE(10_15, 13_0);
 CONTACTS_EXTERN NSString * const CNLabelContactRelationNephewOrCousin                                               NS_AVAILABLE(10_15, 13_0);
 CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandchildOrSiblingsChild                                    NS_AVAILABLE(10_15, 13_0);
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGranddaughterOrNiece                                         NS_AVAILABLE(10_16, 14_0);
-CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandsonOrNephew                                             NS_AVAILABLE(10_16, 14_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGranddaughterOrNiece                                         NS_AVAILABLE(11_0, 14_0);
+CONTACTS_EXTERN NSString * const CNLabelContactRelationGrandsonOrNephew                                             NS_AVAILABLE(11_0, 14_0);
 CONTACTS_EXTERN NSString * const CNLabelContactRelationGreatGrandchildOrSiblingsGrandchild                          NS_AVAILABLE(10_15, 13_0);
 CONTACTS_EXTERN NSString * const CNLabelContactRelationDaughterInLawOrSisterInLaw                                   NS_AVAILABLE(10_15, 13_0);
 CONTACTS_EXTERN NSString * const CNLabelContactRelationSonInLawOrBrotherInLaw                                       NS_AVAILABLE(10_15, 13_0);

```