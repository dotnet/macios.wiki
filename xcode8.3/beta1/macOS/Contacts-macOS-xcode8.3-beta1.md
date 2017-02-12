#Contacts.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNMutablePostalAddress.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNMutablePostalAddress.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNMutablePostalAddress.h	2016-08-09 21:59:11.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNMutablePostalAddress.h	2017-01-16 04:06:32.000000000 -0500
@@ -22,7 +22,9 @@
 
 /*! multi-street address is delimited with carriage returns “\n” */
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *street;
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *subLocality;
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *city;
+@property (copy, NS_NONATOMIC_IOSONLY) NSString *subAdministrativeArea;
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *state;
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *postalCode;
 @property (copy, NS_NONATOMIC_IOSONLY) NSString *country;
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h	2016-08-09 21:59:11.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddress.h	2017-01-16 04:06:32.000000000 -0500
@@ -21,24 +21,29 @@
 
 /*! multi-street address is delimited with carriage returns “\n” */
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *street;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *subLocality;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *city;
+@property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *subAdministrativeArea;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *state;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *postalCode;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *country;
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *ISOCountryCode;
 
 /*! Returns a user displayable property name. */
-+ (NSString*)localizedStringForKey:(NSString *)key;
++ (NSString *)localizedStringForKey:(NSString *)key;
 
 @end
 
 
 // Properties that are always fetched. Can be used with key value coding and observing.
 CONTACTS_EXTERN NSString * const CNPostalAddressStreetKey                            NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNPostalAddressSubLocalityKey                       NS_AVAILABLE(10_12, 10_0);
 CONTACTS_EXTERN NSString * const CNPostalAddressCityKey                              NS_AVAILABLE(10_11, 9_0);
+CONTACTS_EXTERN NSString * const CNPostalAddressSubAdministrativeAreaKey             NS_AVAILABLE(10_12, 10_0);
 CONTACTS_EXTERN NSString * const CNPostalAddressStateKey                             NS_AVAILABLE(10_11, 9_0);
 CONTACTS_EXTERN NSString * const CNPostalAddressPostalCodeKey                        NS_AVAILABLE(10_11, 9_0);
 CONTACTS_EXTERN NSString * const CNPostalAddressCountryKey                           NS_AVAILABLE(10_11, 9_0);
 CONTACTS_EXTERN NSString * const CNPostalAddressISOCountryCodeKey                    NS_AVAILABLE(10_11, 9_0);
 
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddressFormatter.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddressFormatter.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddressFormatter.h	2016-08-09 21:59:11.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPostalAddressFormatter.h	2017-01-16 04:06:32.000000000 -0500
@@ -2,7 +2,7 @@
 //  CNPostalAddressFormatter.h
 //  Contacts
 //
-//  Copyright (c) 2015 Apple Inc. All rights reserved.
+//  Copyright (c) 2015–2016 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>

```