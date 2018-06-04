#Contacts.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactVCardSerialization.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactVCardSerialization.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactVCardSerialization.h	2017-10-25 19:48:48.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNContactVCardSerialization.h	2018-05-15 12:31:44.000000000 -0700
@@ -13,23 +13,49 @@
 @class CNContact;
 
 /*!
- * @abstract Contact vCard support.
+ * @abstract    Contact vCard support.
  *
- * @discussion This converts between a contact and its vCard representation.
+ * @discussion  This converts between a contact and its vCard representation.
  */
 NS_CLASS_AVAILABLE(10_11, 9_0)
 @interface CNContactVCardSerialization : NSObject
 
 /*!
- *  @abstract Descriptor for all contact keys required by vCard serialization
+ * @abstract    Descriptor for all contact keys required by vCard serialization
  *
- *  @discussion This descriptor must be passed to the fetch request if the returned
+ * @discussion  This descriptor must be passed to the fetch request if the returned
  *              contacts are to be serialized with dataWithContacts:error:.
  */
 + (id<CNKeyDescriptor>)descriptorForRequiredKeys;
 
-+ (nullable NSData *)dataWithContacts:(NSArray<CNContact *>*)contacts error:(NSError *__nullable *__nullable)error;
-+ (nullable NSArray<CNContact *>*)contactsWithData:(NSData *)data error:(NSError *__nullable *__nullable)error;
+/*!
+ * @abstract    Serialize contacts to data.
+ *
+ * @discussion  The contacts to be serialized must have been fetched with
+ *              @c +descriptorForRequiredKeys.
+ *
+ * @param       contacts
+ *              The contacts to serialize.
+ *
+ * @param       error
+ *              An optional outparameter. If the serialization fails, this will be set.
+ *
+ * @returns     The encoded data. If the serialization fails, this will be @c nil.
+ */
++ (nullable NSData *)dataWithContacts:(NSArray<CNContact *>*)contacts error:(NSError **)error;
+
+/*!
+ * @abstract    Parse data into contacts.
+ *
+ * @param       data
+ *              The data to parse.
+ *
+ * @param       error
+ *              An optional outparameter. If the parsing fails, this will be set.
+ *
+ * @returns     The parsed contacts. If the parsing fails, this will be @c nil.
+ */
++ (nullable NSArray<CNContact *>*)contactsWithData:(NSData *)data error:(NSError **)error;
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h	2017-10-25 19:48:48.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNError.h	2018-05-15 12:31:44.000000000 -0700
@@ -16,7 +16,8 @@
     CNErrorCodeDataAccessError = 2,
     
     CNErrorCodeAuthorizationDenied = 100,
-    
+    CNErrorCodeNoAccessableWritableContainers NS_ENUM_AVAILABLE(10_13_3, 11_3) = 101,
+
     CNErrorCodeRecordDoesNotExist = 200,
     CNErrorCodeInsertedRecordAlreadyExists = 201,
     CNErrorCodeContainmentCycle = 202,
@@ -35,6 +36,7 @@
     CNErrorCodeClientIdentifierDoesNotExist = 601,
     
     CNErrorCodeVCardMalformed NS_ENUM_AVAILABLE(10_13, 11_0) = 700,
+    CNErrorCodeVCardSummarizationError NS_ENUM_AVAILABLE(10_14, 12_0) = 701,
     
 }  NS_ENUM_AVAILABLE(10_11, 9_0);
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h	2017-10-25 19:48:48.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Contacts.framework/Headers/CNPhoneNumber.h	2018-05-15 12:31:44.000000000 -0700
@@ -23,8 +23,8 @@
 + (nullable instancetype)phoneNumberWithStringValue:(NSString *)stringValue;
 - (nullable instancetype)initWithStringValue:(NSString *)string;
 
-- (instancetype)init NS_DEPRECATED(10_11, 10_13, 9_0, 11_0, "Use initWithStringValue:");
-+ (instancetype)new  NS_DEPRECATED(10_11, 10_13, 9_0, 11_0, "Use phoneNumberWithStringValue:");
+- (null_unspecified instancetype)init NS_DEPRECATED(10_11, 10_13, 9_0, 11_0, "Use initWithStringValue:");
++ (null_unspecified instancetype)new  NS_DEPRECATED(10_11, 10_13, 9_0, 11_0, "Use phoneNumberWithStringValue:");
 
 @property (readonly, copy, NS_NONATOMIC_IOSONLY) NSString *stringValue;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/Contacts.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Contacts.framework/Headers/Contacts.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Contacts.framework/Headers/Contacts.apinotes	2017-10-25 19:48:48.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Contacts.framework/Headers/Contacts.apinotes	2018-05-15 12:31:28.000000000 -0700
@@ -14,3 +14,15 @@
   - Selector: 'defaultContainerIdentifier'
     MethodKind: Instance
     ResultType: "NSString * _Nonnull"
+
+SwiftVersions:
+  - Version: 4
+    Classes:
+    - Name: CNPhoneNumber
+      Methods:
+      - Selector: 'init'
+        MethodKind: Instance
+        ResultType: "CNPhoneNumber * _Nonnull"
+      - Selector: 'new'
+        MethodKind: Class
+        ResultType: "CNPhoneNumber * _Nonnull"

```