#Contacts.framework
https://github.com/xamarin/xamarin-macios/pull/4475

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContact+Predicates.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContact+Predicates.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContact+Predicates.h	2018-06-29 16:30:35.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContact+Predicates.h	2018-07-12 11:48:32.000000000 +0200
@@ -2,7 +2,7 @@
 //  CNContact+Predicates.h
 //  Contacts
 //
-//  Copyright (c) 2015 Apple Inc. All rights reserved.
+//  Copyright (c) 2015–2018 Apple Inc. All rights reserved.
 //
 
 #import <Contacts/CNContact.h>
@@ -24,6 +24,30 @@
  */
 + (NSPredicate *)predicateForContactsMatchingName:(NSString *)name;
 
+/*!
+ * @abstract    Fetch contacts matching an email address.
+ *
+ * @discussion  Use this predicate to find the contact(s) which contain the specified
+ *              email address. The search is not case-sensitive.
+ *
+ * @param       emailAddress
+ *              The email address to search for. Do not include a scheme (e.g., "mailto:").
+ */
++ (NSPredicate *)predicateForContactsMatchingEmailAddress:(NSString *)emailAddress API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0));
+
+/*!
+ * @abstract    Fetch contacts matching a phone number.
+ *
+ * @discussion  If the predicate and contact differ in their use or presence of country
+ *              codes, a best effort will be made to match results; however, inexact
+ *              matches are not guaranteed.
+ *
+ * @param       phoneNumber
+ *              A @c CNPhoneNumber representing the phone number to search for.
+ *              Do not include a scheme (e.g., "tel:").
+ */
++ (NSPredicate *)predicateForContactsMatchingPhoneNumber:(CNPhoneNumber *)phoneNumber API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0));
+
 /*! To fetch contacts matching contact identifiers. */
 + (NSPredicate *)predicateForContactsWithIdentifiers:(NSArray<NSString*> *)identifiers;
 

```