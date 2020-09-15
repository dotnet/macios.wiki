#LaunchServices.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/IconsCore.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/IconsCore.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/IconsCore.h	2020-08-13 13:17:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/IconsCore.h	2020-08-10 13:40:14.000000000 -0400
@@ -760,6 +760,8 @@
    This routine adds a new entry to the IconRef registry. Other clients will be 
    able to access it using the (creator, iconType) pair specified here.
    Lower-case creators are reserved for the system.
+   Consider using RegisterIconRefFromResource() if possible, since the data 
+   registered using RegisterIconRefFromFamily() cannot be purged.
    The iconFamily data is copied and the caller is reponsible for disposing of it.
    This routine increments the reference count of the IconRef. Call ReleaseIconRef() 
    when you're done with it.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h	2020-08-13 13:17:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSInfo.h	2020-08-10 13:40:14.000000000 -0400
@@ -55,7 +55,7 @@
   kLSAttributeNotFoundErr       = -10662, /* An item attribute value could not be found with the specified name*/
   kLSAttributeNotSettableErr    = -10663, /* The attribute is not settable*/
   kLSIncompatibleApplicationVersionErr = -10664, /* The app is incompatible with the current OS*/
-  kLSNoRosettaEnvironmentErr    = -10665, /* PowerPC apps are no longer supported */
+  kLSNoRosettaEnvironmentErr    = -10665, /* The Rosetta environment was required not available*/
   kLSGarbageCollectionUnsupportedErr = -10666, /* Objective-C garbage collection is no longer supported*/
   kLSUnknownErr                 = -10810, /* Unexpected internal error*/
   kLSNotAnApplicationErr        = -10811, /* Item needs to be an application, but is not*/
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSQuarantine.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSQuarantine.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSQuarantine.h	2020-08-13 13:17:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/LSQuarantine.h	2020-08-10 13:40:14.000000000 -0400
@@ -76,7 +76,7 @@
  *
  * kLSQuarantineDataURLKey - value type CFURLRef
  *
- *    The URL from which the data for the quarantined item data was actually streamed
+ *    The URL from which the data for the quarantined item data was actaully streamed
  *    or downloaded, if available.
  *
  *
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h	2020-08-21 13:04:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTCoreTypes.h	2020-08-10 13:40:14.000000000 -0400
@@ -40,7 +40,7 @@
 
 #pragma mark - Abstract base types
 /*
- *  kUTTypeItem   *** DEPRECATED ***
+ *  kUTTypeItem
  *
  *    generic base type for most things
  *    (files, directories)
@@ -48,7 +48,7 @@
  *    UTI: public.item
  *
  *
- *  kUTTypeContent   *** DEPRECATED ***
+ *  kUTTypeContent
  *
  *    base type for anything containing user-viewable document content
  *    (documents, pasteboard data, and document packages.) Types describing
@@ -58,7 +58,7 @@
  *    UTI: public.content
  *
  *
- *  kUTTypeCompositeContent   *** DEPRECATED ***
+ *  kUTTypeCompositeContent
  *
  *    base type for content formats supporting mixed embedded content
  *    (i.e., compound documents)
@@ -67,45 +67,45 @@
  *    conforms to: public.content
  *
  *
- *  kUTTypeMessage   *** DEPRECATED ***
+ *  kUTTypeMessage
  *
  *    base type for messages (email, IM, etc.)
  *
  *    UTI: public.message
  *
  *
- *  kUTTypeContact   *** DEPRECATED ***
+ *  kUTTypeContact
  *
  *    contact information, e.g. for a person, group, organization
  *
  *    UTI: public.contact
  *
  *
- *  kUTTypeArchive   *** DEPRECATED ***
+ *  kUTTypeArchive
  *
  *    an archive of files and directories
  *
  *    UTI: public.archive
  *
  *
- *  kUTTypeDiskImage   *** DEPRECATED ***
+ *  kUTTypeDiskImage
  *
  *    a data item mountable as a volume
  *
  *    UTI: public.disk-image
  *
  */
-extern const CFStringRef kUTTypeItem                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeItem", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeContent                              API_DEPRECATED_WITH_REPLACEMENT("UTTypeContent", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeCompositeContent                     API_DEPRECATED_WITH_REPLACEMENT("UTTypeCompositeContent", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMessage                              API_DEPRECATED_WITH_REPLACEMENT("UTTypeMessage", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeContact                              API_DEPRECATED_WITH_REPLACEMENT("UTTypeContact", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeArchive                              API_DEPRECATED_WITH_REPLACEMENT("UTTypeArchive", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeDiskImage                            API_DEPRECATED_WITH_REPLACEMENT("UTTypeDiskImage", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeItem                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeContent                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCompositeContent                     API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMessage                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeContact                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeArchive                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeDiskImage                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Concrete base types
 /*
- *  kUTTypeData   *** DEPRECATED ***
+ *  kUTTypeData
  *
  *    base type for any sort of simple byte stream,
  *    including files and in-memory data
@@ -114,7 +114,7 @@
  *    conforms to: public.item
  *
  *
- *  kUTTypeDirectory   *** DEPRECATED ***
+ *  kUTTypeDirectory
  *
  *    file system directory 
  *    (includes packages AND folders)
@@ -123,14 +123,14 @@
  *    conforms to: public.item
  *
  *
- *  kUTTypeResolvable   *** DEPRECATED ***
+ *  kUTTypeResolvable
  *
  *    symlink and alias file types conform to this UTI
  *
  *    UTI: com.apple.resolvable
  *
  *
- *  kUTTypeSymLink   *** DEPRECATED ***
+ *  kUTTypeSymLink
  *
  *    a symbolic link
  *
@@ -138,14 +138,14 @@
  *    conforms to: public.item, com.apple.resolvable
  *
  *
- *  kUTTypeExecutable   *** DEPRECATED ***
+ *  kUTTypeExecutable
  *
  *    an executable item
  *    UTI: public.executable
  *    conforms to: public.item
  *
  *
- *  kUTTypeMountPoint   *** DEPRECATED ***
+ *  kUTTypeMountPoint
  *
  *    a volume mount point (resolvable, resolves to the root dir of a volume)
  *
@@ -153,7 +153,7 @@
  *    conforms to: public.item, com.apple.resolvable
  *
  *
- *  kUTTypeAliasFile   *** DEPRECATED ***
+ *  kUTTypeAliasFile
  *
  *    a fully-formed alias file
  *
@@ -161,7 +161,7 @@
  *    conforms to: public.data, com.apple.resolvable
  *
  *
- *  kUTTypeAliasRecord   *** DEPRECATED ***
+ *  kUTTypeAliasRecord
  *
  *    raw alias data
  *
@@ -169,7 +169,7 @@
  *    conforms to: public.data, com.apple.resolvable
  *
  *
- *  kUTTypeURLBookmarkData   *** DEPRECATED ***
+ *  kUTTypeURLBookmarkData
  *
  *    URL bookmark
  *
@@ -177,19 +177,19 @@
  *    conforms to: public.data, com.apple.resolvable
  *
  */
-extern const CFStringRef kUTTypeData                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeData", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeDirectory                            API_DEPRECATED_WITH_REPLACEMENT("UTTypeDirectory", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeResolvable                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeResolvable", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeSymLink                              API_DEPRECATED_WITH_REPLACEMENT("UTTypeSymLink", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeExecutable                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeExecutable", ios(8.0, API_TO_BE_DEPRECATED), macos(10.5, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMountPoint                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeMountPoint", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAliasFile                            API_DEPRECATED_WITH_REPLACEMENT("UTTypeAliasFile", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAliasRecord                          API_DEPRECATED("The Alias Manager is obsolete.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeURLBookmarkData                      API_DEPRECATED_WITH_REPLACEMENT("UTTypeURLBookmarkData", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeData                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeDirectory                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeResolvable                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeSymLink                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeExecutable                           API_AVAILABLE( ios(8.0), macos(10.5), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMountPoint                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAliasFile                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAliasRecord                          API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeURLBookmarkData                      API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - URL types
 /*
- *  kUTTypeURL   *** DEPRECATED ***
+ *  kUTTypeURL
  *
  *    The bytes of a URL
  *    (OSType 'url ')
@@ -198,7 +198,7 @@
  *    conforms to: public.data
  *
  *
- *  kUTTypeFileURL   *** DEPRECATED ***
+ *  kUTTypeFileURL
  *
  *    The text of a "file:" URL 
  *    (OSType 'furl')
@@ -207,12 +207,12 @@
  *    conforms to: public.url
  *
  */
-extern const CFStringRef kUTTypeURL                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypeURL", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeFileURL                              API_DEPRECATED_WITH_REPLACEMENT("UTTypeFileURL", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeURL                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeFileURL                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Text types
 /*
- *  kUTTypeText   *** DEPRECATED ***
+ *  kUTTypeText
  *
  *    base type for all text-encoded data, 
  *    including text with markup (HTML, RTF, etc.)
@@ -221,7 +221,7 @@
  *    conforms to: public.data, public.content
  *
  *
- *  kUTTypePlainText   *** DEPRECATED ***
+ *  kUTTypePlainText
  *
  *    text with no markup, unspecified encoding
  *
@@ -229,7 +229,7 @@
  *    conforms to: public.text
  *
  *
- *  kUTTypeUTF8PlainText   *** DEPRECATED ***
+ *  kUTTypeUTF8PlainText
  *
  *    plain text, UTF-8 encoding
  *    (OSType 'utf8', NSPasteboardType "NSStringPBoardType")
@@ -238,7 +238,7 @@
  *    conforms to: public.plain-text
  *
  *
- *  kUTTypeUTF16ExternalPlainText   *** DEPRECATED ***
+ *  kUTTypeUTF16ExternalPlainText
  *
  *    plain text, UTF-16 encoding, with BOM, or if BOM 
  *    is not present, has "external representation" 
@@ -249,7 +249,7 @@
  *    conforms to: public.plain-text
  *
  *
- *  kUTTypeUTF16PlainText   *** DEPRECATED ***
+ *  kUTTypeUTF16PlainText
  *
  *    plain text, UTF-16 encoding, native byte order, optional BOM
  *    (OSType 'utxt')
@@ -258,7 +258,7 @@
  *    conforms to: public.plain-text
  *
  *
- *  kUTTypeDelimitedText   *** DEPRECATED ***
+ *  kUTTypeDelimitedText
  *
  *    text containing delimited values
  *
@@ -266,7 +266,7 @@
  *    conforms to: public.text
  *
  *
- *  kUTTypeCommaSeparatedText   *** DEPRECATED ***
+ *  kUTTypeCommaSeparatedText
  *
  *    text containing comma-separated values (.csv)
  *
@@ -274,7 +274,7 @@
  *    conforms to: public.delimited-values-text
  *
  *
- *  kUTTypeTabSeparatedText   *** DEPRECATED ***
+ *  kUTTypeTabSeparatedText
  *
  *    text containing tab-separated values
  *
@@ -282,7 +282,7 @@
  *    conforms to: public.delimited-values-text
  *
  *
- *  kUTTypeUTF8TabSeparatedText   *** DEPRECATED ***
+ *  kUTTypeUTF8TabSeparatedText
  *
  *    UTF-8 encoded text containing tab-separated values
  *
@@ -290,7 +290,7 @@
  *    conforms to: public.tab-separated-values-text, public.utf8-plain-text
  *
  *
- *  kUTTypeRTF   *** DEPRECATED ***
+ *  kUTTypeRTF
  *
  *    Rich Text Format
  *
@@ -298,20 +298,20 @@
  *    conforms to: public.text
  *
  */
-extern const CFStringRef kUTTypeText                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeText", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePlainText                            API_DEPRECATED_WITH_REPLACEMENT("UTTypePlainText", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeUTF8PlainText                        API_DEPRECATED_WITH_REPLACEMENT("UTTypeUTF8PlainText", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeUTF16ExternalPlainText               API_DEPRECATED_WITH_REPLACEMENT("UTTypeUTF16ExternalPlainText", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeUTF16PlainText                       API_DEPRECATED_WITH_REPLACEMENT("UTTypeUTF16PlainText", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeDelimitedText                        API_DEPRECATED_WITH_REPLACEMENT("UTTypeDelimitedText", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeCommaSeparatedText                   API_DEPRECATED_WITH_REPLACEMENT("UTTypeCommaSeparatedText", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeTabSeparatedText                     API_DEPRECATED_WITH_REPLACEMENT("UTTypeTabSeparatedText", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeUTF8TabSeparatedText                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeUTF8TabSeparatedText", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeRTF                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypeRTF", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeText                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePlainText                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUTF8PlainText                        API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUTF16ExternalPlainText               API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUTF16PlainText                       API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeDelimitedText                        API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCommaSeparatedText                   API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeTabSeparatedText                     API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUTF8TabSeparatedText                 API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeRTF                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Markup languages
 /*
- *  kUTTypeHTML   *** DEPRECATED ***
+ *  kUTTypeHTML
  *
  *    HTML, any version
  *
@@ -319,7 +319,7 @@
  *    conforms to: public.text
  *
  *
- *  kUTTypeXML   *** DEPRECATED ***
+ *  kUTTypeXML
  *
  *    generic XML
  *
@@ -327,12 +327,12 @@
  *    conforms to: public.text
  *
  */
-extern const CFStringRef kUTTypeHTML                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeHTML", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeXML                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypeXML", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeHTML                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeXML                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Programming languages
 /*
- *  kUTTypeSourceCode   *** DEPRECATED ***
+ *  kUTTypeSourceCode
  *
  *    abstract type for source code (any language)
  *
@@ -340,7 +340,7 @@
  *    conforms to: public.plain-text
  *
  *
- *  kUTTypeAssemblyLanguageSource   *** DEPRECATED ***
+ *  kUTTypeAssemblyLanguageSource
  *
  *    assembly language source (.s)
  *
@@ -348,7 +348,7 @@
  *    conforms to: public.source-code
  *
  *
- *  kUTTypeCSource   *** DEPRECATED ***
+ *  kUTTypeCSource
  *
  *    C source code (.c)
  *
@@ -356,7 +356,7 @@
  *    conforms to: public.source-code
  *
  *
- *  kUTTypeObjectiveCSource   *** DEPRECATED ***
+ *  kUTTypeObjectiveCSource
  *
  *    Objective-C source code (.m)
  *
@@ -364,7 +364,7 @@
  *    conforms to: public.source-code
  *
  *
- *  kUTTypeSwiftSource   *** DEPRECATED ***
+ *  kUTTypeSwiftSource
  *
  *    Swift source code (.swift)
  *
@@ -372,7 +372,7 @@
  *    conforms to: public.source-code
  *
  *
- *  kUTTypeCPlusPlusSource   *** DEPRECATED ***
+ *  kUTTypeCPlusPlusSource
  *
  *    C++ source code (.cp, etc.)
  *
@@ -380,7 +380,7 @@
  *    conforms to: public.source-code
  *
  *
- *  kUTTypeObjectiveCPlusPlusSource   *** DEPRECATED ***
+ *  kUTTypeObjectiveCPlusPlusSource
  *
  *    Objective-C++ source code
  *
@@ -388,7 +388,7 @@
  *    conforms to: public.source-code
  *
  *
- *  kUTTypeCHeader   *** DEPRECATED ***
+ *  kUTTypeCHeader
  *
  *    C header
  *
@@ -396,7 +396,7 @@
  *    conforms to: public.source-code
  *
  *
- *  kUTTypeCPlusPlusHeader   *** DEPRECATED ***
+ *  kUTTypeCPlusPlusHeader
  *
  *    C++ header
  *
@@ -404,7 +404,7 @@
  *    conforms to: public.source-code
  *
  *
- *  kUTTypeJavaSource   *** DEPRECATED ***
+ *  kUTTypeJavaSource
  *
  *    Java source code
  *
@@ -412,20 +412,20 @@
  *    conforms to: public.source-code
  *
  */
-extern const CFStringRef kUTTypeSourceCode                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeSourceCode", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAssemblyLanguageSource               API_DEPRECATED_WITH_REPLACEMENT("UTTypeAssemblyLanguageSource", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeCSource                              API_DEPRECATED_WITH_REPLACEMENT("UTTypeCSource", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeObjectiveCSource                     API_DEPRECATED_WITH_REPLACEMENT("UTTypeObjectiveCSource", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeSwiftSource                          API_DEPRECATED_WITH_REPLACEMENT("UTTypeSwiftSource", ios(9.0, API_TO_BE_DEPRECATED), macos(10.11, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeCPlusPlusSource                      API_DEPRECATED_WITH_REPLACEMENT("UTTypeCPlusPlusSource", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeObjectiveCPlusPlusSource             API_DEPRECATED_WITH_REPLACEMENT("UTTypeObjectiveCPlusPlusSource", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeCHeader                              API_DEPRECATED_WITH_REPLACEMENT("UTTypeCHeader", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeCPlusPlusHeader                      API_DEPRECATED_WITH_REPLACEMENT("UTTypeCPlusPlusHeader", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeJavaSource                           API_DEPRECATED("Java support is no longer provided by this operating system. Install a JDK to use Java.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeSourceCode                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAssemblyLanguageSource               API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCSource                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeObjectiveCSource                     API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeSwiftSource                          API_AVAILABLE( ios(9.0), macos(10.11), tvos(9.0), watchos(2.0) );
+extern const CFStringRef kUTTypeCPlusPlusSource                      API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeObjectiveCPlusPlusSource             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCHeader                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCPlusPlusHeader                      API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJavaSource                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Scripting languages
 /*
- *  kUTTypeScript   *** DEPRECATED ***
+ *  kUTTypeScript
  *
  *    scripting language source
  *
@@ -433,7 +433,7 @@
  *    conforms to: public.source-code
  *
  *
- *  kUTTypeAppleScript   *** DEPRECATED ***
+ *  kUTTypeAppleScript
  *
  *    AppleScript text format (.applescript)
  *
@@ -441,7 +441,7 @@
  *    conforms to: public.script
  *
  *
- *  kUTTypeOSAScript   *** DEPRECATED ***
+ *  kUTTypeOSAScript
  *
  *    Open Scripting Architecture script binary format (.scpt)
  *
@@ -449,7 +449,7 @@
  *    conforms to: public.data, public.script
  *
  *
- *  kUTTypeOSAScriptBundle   *** DEPRECATED ***
+ *  kUTTypeOSAScriptBundle
  *
  *    Open Scripting Architecture script bundle format (.scptd)
  *
@@ -457,7 +457,7 @@
  *    conforms to: com.apple.bundle, com.apple.package, public.script
  *
  *
- *  kUTTypeJavaScript   *** DEPRECATED ***
+ *  kUTTypeJavaScript
  *
  *    JavaScript source code
  *
@@ -465,7 +465,7 @@
  *    conforms to: public.source-code, public.executable
  *
  *
- *  kUTTypeShellScript   *** DEPRECATED ***
+ *  kUTTypeShellScript
  *
  *    base type for shell scripts
  *
@@ -473,7 +473,7 @@
  *    conforms to: public.script
  *
  *
- *  kUTTypePerlScript   *** DEPRECATED ***
+ *  kUTTypePerlScript
  *
  *    Perl script
  *
@@ -481,7 +481,7 @@
  *    conforms to: public.shell-script
  *
  *
- *  kUTTypePythonScript   *** DEPRECATED ***
+ *  kUTTypePythonScript
  *
  *    Python script
  *
@@ -489,7 +489,7 @@
  *    conforms to: public.shell-script
  *
  *
- *  kUTTypeRubyScript   *** DEPRECATED ***
+ *  kUTTypeRubyScript
  *
  *    Ruby script
  *
@@ -497,7 +497,7 @@
  *    conforms to: public.shell-script
  *
  *
- *  kUTTypePHPScript   *** DEPRECATED ***
+ *  kUTTypePHPScript
  *
  *    PHP script
  *
@@ -505,20 +505,20 @@
  *    conforms to: public.shell-script
  *
  */
-extern const CFStringRef kUTTypeScript                               API_DEPRECATED_WITH_REPLACEMENT("UTTypeScript", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAppleScript                          API_DEPRECATED_WITH_REPLACEMENT("UTTypeAppleScript", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeOSAScript                            API_DEPRECATED_WITH_REPLACEMENT("UTTypeOSAScript", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeOSAScriptBundle                      API_DEPRECATED_WITH_REPLACEMENT("UTTypeOSAScriptBundle", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeJavaScript                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeJavaScript", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeShellScript                          API_DEPRECATED_WITH_REPLACEMENT("UTTypeShellScript", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePerlScript                           API_DEPRECATED_WITH_REPLACEMENT("UTTypePerlScript", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePythonScript                         API_DEPRECATED_WITH_REPLACEMENT("UTTypePythonScript", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeRubyScript                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeRubyScript", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePHPScript                            API_DEPRECATED_WITH_REPLACEMENT("UTTypePHPScript", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeScript                               API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAppleScript                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeOSAScript                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeOSAScriptBundle                      API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJavaScript                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeShellScript                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePerlScript                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePythonScript                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeRubyScript                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePHPScript                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Serialized data types
 /*
- *  kUTTypeJSON   *** DEPRECATED ***
+ *  kUTTypeJSON
  *
  *    JavaScript object notation (JSON) data
  *    NOTE: JSON almost but doesn't quite conform to
@@ -528,7 +528,7 @@
  *    conforms to: public.text
  *
  *
- *  kUTTypePropertyList   *** DEPRECATED ***
+ *  kUTTypePropertyList
  *
  *    base type for property lists
  *
@@ -536,7 +536,7 @@
  *    conforms to: public.data
  *
  *
- *  kUTTypeXMLPropertyList   *** DEPRECATED ***
+ *  kUTTypeXMLPropertyList
  *
  *    XML property list
  *
@@ -544,7 +544,7 @@
  *    conforms to: public.xml, com.apple.property-list
  *
  *
- *  kUTTypeBinaryPropertyList   *** DEPRECATED ***
+ *  kUTTypeBinaryPropertyList
  *
  *    XML property list
  *
@@ -552,14 +552,14 @@
  *    conforms to: com.apple.property-list
  *
  */
-extern const CFStringRef kUTTypeJSON                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeJSON", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePropertyList                         API_DEPRECATED_WITH_REPLACEMENT("UTTypePropertyList", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeXMLPropertyList                      API_DEPRECATED_WITH_REPLACEMENT("UTTypeXMLPropertyList", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeBinaryPropertyList                   API_DEPRECATED_WITH_REPLACEMENT("UTTypeBinaryPropertyList", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeJSON                                 API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePropertyList                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeXMLPropertyList                      API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBinaryPropertyList                   API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Composite content types
 /*
- *  kUTTypePDF   *** DEPRECATED ***
+ *  kUTTypePDF
  *
  *    Adobe PDF
  *
@@ -567,7 +567,7 @@
  *    conforms to: public.data, public.composite-content
  *
  *
- *  kUTTypeRTFD   *** DEPRECATED ***
+ *  kUTTypeRTFD
  *
  *    Rich Text Format Directory 
  *    (RTF with content embedding, on-disk format)
@@ -576,7 +576,7 @@
  *    conforms to: com.apple.package, public.composite-content
  *
  *
- *  kUTTypeFlatRTFD   *** DEPRECATED ***
+ *  kUTTypeFlatRTFD
  *
  *    Flattened RTFD (pasteboard format)
  *
@@ -584,7 +584,7 @@
  *    conforms to: public.data, public.composite-content
  *
  *
- *  kUTTypeTXNTextAndMultimediaData   *** DEPRECATED ***
+ *  kUTTypeTXNTextAndMultimediaData
  *
  *    MLTE (Textension) format for mixed text & multimedia data
  *    (OSType 'txtn')
@@ -593,23 +593,23 @@
  *    conforms to: public.data, public.composite-content
  *
  *
- *  kUTTypeWebArchive   *** DEPRECATED ***
+ *  kUTTypeWebArchive
  *
  *    The WebKit webarchive format
  *
  *    UTI: com.apple.webarchive
  *    conforms to: public.data, public.composite-content
  */
-extern const CFStringRef kUTTypePDF                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypePDF", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeRTFD                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeRTFD", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeFlatRTFD                             API_DEPRECATED_WITH_REPLACEMENT("UTTypeFlatRTFD", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeTXNTextAndMultimediaData             API_DEPRECATED("The Multilingual Text Engine is obsolete.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeWebArchive                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeWebArchive", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypePDF                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeRTFD                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeFlatRTFD                             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeTXNTextAndMultimediaData             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeWebArchive                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Image content types
 /*
- *  kUTTypeImage   *** DEPRECATED ***
+ *  kUTTypeImage
  *
  *    abstract image data
  *
@@ -617,7 +617,7 @@
  *    conforms to: public.data, public.content
  *
  *
- *  kUTTypeJPEG   *** DEPRECATED ***
+ *  kUTTypeJPEG
  *
  *    JPEG image
  *
@@ -625,7 +625,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypeJPEG2000   *** DEPRECATED ***
+ *  kUTTypeJPEG2000
  *
  *    JPEG-2000 image
  *
@@ -633,7 +633,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypeTIFF   *** DEPRECATED ***
+ *  kUTTypeTIFF
  *
  *    TIFF image
  *
@@ -641,7 +641,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypePICT   *** DEPRECATED ***
+ *  kUTTypePICT
  *
  *    Quickdraw PICT format
  *
@@ -649,7 +649,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypeGIF   *** DEPRECATED ***
+ *  kUTTypeGIF
  *
  *    GIF image
  *
@@ -657,7 +657,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypePNG   *** DEPRECATED ***
+ *  kUTTypePNG
  *
  *    PNG image
  *
@@ -665,7 +665,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypeQuickTimeImage   *** DEPRECATED ***
+ *  kUTTypeQuickTimeImage
  *
  *    QuickTime image format (OSType 'qtif')
  *
@@ -673,7 +673,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypeAppleICNS   *** DEPRECATED ***
+ *  kUTTypeAppleICNS
  *
  *    Apple icon data
  *
@@ -681,7 +681,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypeBMP   *** DEPRECATED ***
+ *  kUTTypeBMP
  *
  *    Windows bitmap
  *
@@ -689,7 +689,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypeICO   *** DEPRECATED ***
+ *  kUTTypeICO
  *
  *    Windows icon data
  *
@@ -697,7 +697,7 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypeRawImage   *** DEPRECATED ***
+ *  kUTTypeRawImage
  *
  *    base type for raw image data (.raw)
  *
@@ -705,14 +705,14 @@
  *    conforms to: public.image
  *
  *
- *  kUTTypeScalableVectorGraphics   *** DEPRECATED ***
+ *  kUTTypeScalableVectorGraphics
  *
  *    SVG image
  *
  *    UTI: public.svg-image
  *    conforms to: public.image
  *
- *  kUTTypeLivePhoto   *** DEPRECATED ***
+ *  kUTTypeLivePhoto
  *
  *    Live Photo
  *
@@ -720,24 +720,24 @@
  *
  *
  */
-extern const CFStringRef kUTTypeImage                                API_DEPRECATED_WITH_REPLACEMENT("UTTypeImage", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeJPEG                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeJPEG", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeJPEG2000                             API_DEPRECATED("JPEG2000 is no longer supported by this operating system.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeTIFF                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeTIFF", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePICT                                 API_DEPRECATED("QuickDraw is obsolete.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeGIF                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypeGIF", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePNG                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypePNG", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeQuickTimeImage                       API_DEPRECATED("The QuickTime Image file format is obsolete.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAppleICNS                            API_DEPRECATED_WITH_REPLACEMENT("UTTypeICNS", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeBMP                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypeBMP", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeICO                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypeICO", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeRawImage                             API_DEPRECATED_WITH_REPLACEMENT("UTTypeRAWImage", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeScalableVectorGraphics               API_DEPRECATED_WITH_REPLACEMENT("UTTypeSVG", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeLivePhoto                            API_DEPRECATED_WITH_REPLACEMENT("UTTypeLivePhoto", ios(9.1, API_TO_BE_DEPRECATED), macos(10.12, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(2.1, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeImage                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJPEG                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJPEG2000                             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeTIFF                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePICT                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeGIF                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePNG                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeQuickTimeImage                       API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAppleICNS                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBMP                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeICO                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeRawImage                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeScalableVectorGraphics               API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeLivePhoto                            API_AVAILABLE( ios(9.1), macos(10.12), tvos(9.0), watchos(2.1) );
 
 #pragma mark - Audiovisual content types
 /*
- *  kUTTypeAudiovisualContent   *** DEPRECATED ***
+ *  kUTTypeAudiovisualContent
  *
  *    audio and/or video content
  *
@@ -745,7 +745,7 @@
  *    conforms to: public.data, public.content
  *
  *
- *  kUTTypeMovie   *** DEPRECATED ***
+ *  kUTTypeMovie
  *
  *    A media format which may contain both video and audio
  *    Corresponds to what users would label a "movie"
@@ -754,7 +754,7 @@
  *    conforms to: public.audiovisual-content
  *
  *
- *  kUTTypeVideo   *** DEPRECATED ***
+ *  kUTTypeVideo
  *
  *    pure video (no audio)
  *
@@ -762,7 +762,7 @@
  *    conforms to: public.movie
  *
  *
- *  kUTTypeAudio   *** DEPRECATED ***
+ *  kUTTypeAudio
  *
  *    pure audio (no video)
  *
@@ -770,7 +770,7 @@
  *    conforms to: public.audiovisual-content
  *
  *
- *  kUTTypeQuickTimeMovie   *** DEPRECATED ***
+ *  kUTTypeQuickTimeMovie
  *
  *    QuickTime movie
  *
@@ -778,7 +778,7 @@
  *    conforms to: public.movie
  *
  *
- *  kUTTypeMPEG   *** DEPRECATED ***
+ *  kUTTypeMPEG
  *
  *    MPEG-1 or MPEG-2 movie
  *
@@ -786,7 +786,7 @@
  *    conforms to: public.movie
  *
  *
- *  kUTTypeMPEG2Video   *** DEPRECATED ***
+ *  kUTTypeMPEG2Video
  *
  *    MPEG-2 video
  *
@@ -794,7 +794,7 @@
  *    conforms to: public.video
  *
  *
- *  kUTTypeMPEG2TransportStream   *** DEPRECATED ***
+ *  kUTTypeMPEG2TransportStream
  *
  *    MPEG-2 Transport Stream movie format
  *
@@ -802,7 +802,7 @@
  *    conforms to: public.movie
  *
  *
- *  kUTTypeMP3   *** DEPRECATED ***
+ *  kUTTypeMP3
  *
  *    MP3 audio
  *
@@ -810,7 +810,7 @@
  *    conforms to: public.audio
  *
  *
- *  kUTTypeMPEG4   *** DEPRECATED ***
+ *  kUTTypeMPEG4
  *
  *    MPEG-4 movie
  *
@@ -818,7 +818,7 @@
  *    conforms to: public.movie
  *
  *
- *  kUTTypeMPEG4Audio   *** DEPRECATED ***
+ *  kUTTypeMPEG4Audio
  *
  *    MPEG-4 audio layer
  *
@@ -826,7 +826,7 @@
  *    conforms to: public.mpeg-4, public.audio
  *
  *
- *  kUTTypeAppleProtectedMPEG4Audio   *** DEPRECATED ***
+ *  kUTTypeAppleProtectedMPEG4Audio
  *
  *    Apple protected MPEG4 format
  *    (.m4p, iTunes music store format)
@@ -835,7 +835,7 @@
  *    conforms to: public.audio
  *
  *
- *  kUTTypeAppleProtectedMPEG4Video   *** DEPRECATED ***
+ *  kUTTypeAppleProtectedMPEG4Video
  *
  *    Apple protected MPEG-4 movie
  *
@@ -843,7 +843,7 @@
  *    conforms to: com.apple.m4v-video
  *
  *
- *  kUTTypeAVIMovie   *** DEPRECATED ***
+ *  kUTTypeAVIMovie
  *
  *    Audio Video Interleaved (AVI) movie format
  *
@@ -851,7 +851,7 @@
  *    conforms to: public.movie
  *
  *
- *  kUTTypeAudioInterchangeFileFormat   *** DEPRECATED ***
+ *  kUTTypeAudioInterchangeFileFormat
  *
  *    AIFF audio format
  *
@@ -859,7 +859,7 @@
  *    conforms to: public.aifc-audio
  *
  *
- *  kUTTypeWaveformAudio   *** DEPRECATED ***
+ *  kUTTypeWaveformAudio
  *
  *    Waveform audio format (.wav)
  *
@@ -867,7 +867,7 @@
  *    conforms to: public.audio
  *
  *
- *  kUTTypeMIDIAudio   *** DEPRECATED ***
+ *  kUTTypeMIDIAudio
  *
  *    MIDI audio format
  *
@@ -876,33 +876,33 @@
  *
  *
  */
-extern const CFStringRef kUTTypeAudiovisualContent                   API_DEPRECATED_WITH_REPLACEMENT("UTTypeAudiovisualContent", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMovie                                API_DEPRECATED_WITH_REPLACEMENT("UTTypeMovie", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeVideo                                API_DEPRECATED_WITH_REPLACEMENT("UTTypeVideo", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAudio                                API_DEPRECATED_WITH_REPLACEMENT("UTTypeAudio", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeQuickTimeMovie                       API_DEPRECATED_WITH_REPLACEMENT("UTTypeQuickTimeMovie", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMPEG                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeMPEG", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMPEG2Video                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeMPEG2Video", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMPEG2TransportStream                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeMPEG2TransportStream", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMP3                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypeMP3", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMPEG4                                API_DEPRECATED_WITH_REPLACEMENT("UTTypeMPEG4Video", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMPEG4Audio                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeMPEG4Audio", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAppleProtectedMPEG4Audio             API_DEPRECATED_WITH_REPLACEMENT("UTTypeAppleProtectedMPEG4Audio", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAppleProtectedMPEG4Video             API_DEPRECATED_WITH_REPLACEMENT("UTTypeAppleProtectedMPEG4Video", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAVIMovie                             API_DEPRECATED_WITH_REPLACEMENT("UTTypeAVI", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeAudioInterchangeFileFormat           API_DEPRECATED_WITH_REPLACEMENT("UTTypeAIFF", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeWaveformAudio                        API_DEPRECATED_WITH_REPLACEMENT("UTTypeWAV", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeMIDIAudio                            API_DEPRECATED_WITH_REPLACEMENT("UTTypeMIDI", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeAudiovisualContent                   API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMovie                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeVideo                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAudio                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeQuickTimeMovie                       API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG                                 API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG2Video                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG2TransportStream                 API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMP3                                  API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG4                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMPEG4Audio                           API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAppleProtectedMPEG4Audio             API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAppleProtectedMPEG4Video             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAVIMovie                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeAudioInterchangeFileFormat           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeWaveformAudio                        API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeMIDIAudio                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 /*
- *  kUTTypePlaylist   *** DEPRECATED ***
+ *  kUTTypePlaylist
  *
  *    base type for playlists
  *
  *    UTI: public.playlist
  *
  *
- *  kUTTypeM3UPlaylist   *** DEPRECATED ***
+ *  kUTTypeM3UPlaylist
  *
  *    M3U or M3U8 playlist
  *
@@ -910,12 +910,12 @@
  *    conforms to: public.text, public.playlist
  *
  */
-extern const CFStringRef kUTTypePlaylist                             API_DEPRECATED_WITH_REPLACEMENT("UTTypePlaylist", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeM3UPlaylist                          API_DEPRECATED_WITH_REPLACEMENT("UTTypeM3UPlaylist", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypePlaylist                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeM3UPlaylist                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Directory types
 /*
- *  kUTTypeFolder   *** DEPRECATED ***
+ *  kUTTypeFolder
  *
  *    a user-browsable directory (i.e., not a package)
  *
@@ -923,7 +923,7 @@
  *    conforms to: public.directory
  *
  *
- *  kUTTypeVolume   *** DEPRECATED ***
+ *  kUTTypeVolume
  *
  *    the root folder of a volume/mount point
  *
@@ -931,7 +931,7 @@
  *    conforms to: public.folder
  *
  *
- *  kUTTypePackage   *** DEPRECATED ***
+ *  kUTTypePackage
  *
  *    a packaged directory
  *
@@ -939,7 +939,7 @@
  *    conforms to: public.directory
  *
  *
- *  kUTTypeBundle   *** DEPRECATED ***
+ *  kUTTypeBundle
  *
  *    a directory conforming to one of the CFBundle layouts
  *
@@ -947,7 +947,7 @@
  *    conforms to: public.directory
  *
  *
- *  kUTTypePluginBundle   *** DEPRECATED ***
+ *  kUTTypePluginBundle
  *
  *    base type for bundle-based plugins
  *
@@ -955,7 +955,7 @@
  *    conforms to: com.apple.bundle, com.apple.package
  *
  *
- *  kUTTypeSpotlightImporter   *** DEPRECATED ***
+ *  kUTTypeSpotlightImporter
  *
  *    a Spotlight metadata importer
  *
@@ -963,7 +963,7 @@
  *    conforms to: com.apple.plugin
  *
  *
- *  kUTTypeQuickLookGenerator   *** DEPRECATED ***
+ *  kUTTypeQuickLookGenerator
  *
  *    a QuickLook preview generator
  *
@@ -971,7 +971,7 @@
  *    conforms to: com.apple.plugin
  *
  *
- *  kUTTypeXPCService   *** DEPRECATED ***
+ *  kUTTypeXPCService
  *
  *    an XPC service
  *
@@ -979,7 +979,7 @@
  *    conforms to: com.apple.bundle, com.apple.package
  *
  *
- *  kUTTypeFramework   *** DEPRECATED ***
+ *  kUTTypeFramework
  *
  *    a Mac OS X framework
  *
@@ -987,20 +987,20 @@
  *    conforms to: com.apple.bundle
  *
  */
-extern const CFStringRef kUTTypeFolder                               API_DEPRECATED_WITH_REPLACEMENT("UTTypeFolder", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeVolume                               API_DEPRECATED_WITH_REPLACEMENT("UTTypeVolume", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePackage                              API_DEPRECATED_WITH_REPLACEMENT("UTTypePackage", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeBundle                               API_DEPRECATED_WITH_REPLACEMENT("UTTypeBundle", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePluginBundle                         API_DEPRECATED_WITH_REPLACEMENT("UTTypePluginBundle", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeSpotlightImporter                    API_DEPRECATED_WITH_REPLACEMENT("UTTypeSpotlightImporter", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeQuickLookGenerator                   API_DEPRECATED_WITH_REPLACEMENT("UTTypeQuickLookGenerator", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeXPCService                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeXPCService", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeFramework                            API_DEPRECATED_WITH_REPLACEMENT("UTTypeFramework", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeFolder                               API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeVolume                               API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePackage                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBundle                               API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePluginBundle                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeSpotlightImporter                    API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeQuickLookGenerator                   API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeXPCService                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeFramework                            API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Application and executable types
 /*
- *  kUTTypeApplication   *** DEPRECATED ***
+ *  kUTTypeApplication
  *
  *    base type for OS X applications, launchable items
  *
@@ -1008,7 +1008,7 @@
  *    conforms to: public.executable
  *
  *
- *  kUTTypeApplicationBundle   *** DEPRECATED ***
+ *  kUTTypeApplicationBundle
  *
  *    a bundled application
  *
@@ -1016,7 +1016,7 @@
  *    conforms to: com.apple.application, com.apple.bundle, com.apple.package
  *
  *
- *  kUTTypeApplicationFile   *** DEPRECATED ***
+ *  kUTTypeApplicationFile
  *
  *    a single-file Carbon/Classic application 
  *
@@ -1024,7 +1024,7 @@
  *    conforms to: com.apple.application, public.data
  *
  *
- *  kUTTypeUnixExecutable   *** DEPRECATED ***
+ *  kUTTypeUnixExecutable
  *
  *    a UNIX executable (flat file)
  *
@@ -1032,7 +1032,7 @@
  *    conforms to: public.data, public.executable
  *
  *
- *  kUTTypeWindowsExecutable   *** DEPRECATED ***
+ *  kUTTypeWindowsExecutable
  *
  *    a Windows executable (.exe files)
  *
@@ -1040,7 +1040,7 @@
  *    conforms to: public.data, public.executable
  *
  *
- *  kUTTypeJavaClass   *** DEPRECATED ***
+ *  kUTTypeJavaClass
  *
  *    a Java class
  *
@@ -1048,7 +1048,7 @@
  *    conforms to: public.data, public.executable
  *
  *
- *  kUTTypeJavaArchive   *** DEPRECATED ***
+ *  kUTTypeJavaArchive
  *
  *    a Java archive (.jar)
  *
@@ -1056,7 +1056,7 @@
  *    conforms to: public.zip-archive, public.executable
  *
  *
- *  kUTTypeSystemPreferencesPane   *** DEPRECATED ***
+ *  kUTTypeSystemPreferencesPane
  *
  *    a System Preferences pane
  *
@@ -1065,22 +1065,22 @@
  *
  */
 // Abstract executable types
-extern const CFStringRef kUTTypeApplication                          API_DEPRECATED_WITH_REPLACEMENT("UTTypeApplication", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeApplicationBundle                    API_DEPRECATED_WITH_REPLACEMENT("UTTypeApplicationBundle", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeApplicationFile                      API_DEPRECATED_WITH_REPLACEMENT("Classic applications are obsolete.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeUnixExecutable                       API_DEPRECATED_WITH_REPLACEMENT("UTTypeUnixExecutable", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeApplication                          API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeApplicationBundle                    API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeApplicationFile                      API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeUnixExecutable                       API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 // Other platform binaries
-extern const CFStringRef kUTTypeWindowsExecutable                    API_DEPRECATED_WITH_REPLACEMENT("UTTypeEXE", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeJavaClass                            API_DEPRECATED("Java support is no longer provided by this operating system. Install a JDK to use Java.", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeJavaArchive                          API_DEPRECATED("Java support is no longer provided by this operating system. Install a JDK to use Java.", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeWindowsExecutable                    API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJavaClass                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeJavaArchive                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 // Misc. binaries
-extern const CFStringRef kUTTypeSystemPreferencesPane                API_DEPRECATED_WITH_REPLACEMENT("UTTypeSystemPreferencesPane", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeSystemPreferencesPane                API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Archival and compression types
 /*
- *  kUTTypeGNUZipArchive   *** DEPRECATED ***
+ *  kUTTypeGNUZipArchive
  *
  *    a GNU zip archive (gzip)
  *
@@ -1088,7 +1088,7 @@
  *    conforms to: public.data, public.archive
  *
  *
- *  kUTTypeBzip2Archive   *** DEPRECATED ***
+ *  kUTTypeBzip2Archive
  *
  *    a bzip2 archive (.bz2)
  *
@@ -1096,7 +1096,7 @@
  *    conforms to: public.data, public.archive
  *
  *
- *  kUTTypeZipArchive   *** DEPRECATED ***
+ *  kUTTypeZipArchive
  *
  *    a zip archive
  *
@@ -1104,14 +1104,14 @@
  *    conforms to: com.pkware.zip-archive
  *
  */
-extern const CFStringRef kUTTypeGNUZipArchive                        API_DEPRECATED_WITH_REPLACEMENT("UTTypeGZIP", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeBzip2Archive                         API_DEPRECATED_WITH_REPLACEMENT("UTTypeBZ2", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeZipArchive                           API_DEPRECATED_WITH_REPLACEMENT("UTTypeZIP", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeGNUZipArchive                        API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBzip2Archive                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeZipArchive                           API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Document types
 /*
- *  kUTTypeSpreadsheet   *** DEPRECATED ***
+ *  kUTTypeSpreadsheet
  *
  *    base spreadsheet document type
  *
@@ -1119,7 +1119,7 @@
  *    conforms to: public.content
  *
  *
- *  kUTTypePresentation   *** DEPRECATED ***
+ *  kUTTypePresentation
  *
  *    base presentation document type
  *
@@ -1127,21 +1127,21 @@
  *    conforms to: public.composite-content
  *
  *
- *  kUTTypeDatabase   *** DEPRECATED ***
+ *  kUTTypeDatabase
  *
  *    a database store
  *
  *    UTI: public.database
  *
  */
-extern const CFStringRef kUTTypeSpreadsheet                          API_DEPRECATED_WITH_REPLACEMENT("UTTypeSpreadsheet", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePresentation                         API_DEPRECATED_WITH_REPLACEMENT("UTTypePresentation", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeDatabase                             API_DEPRECATED_WITH_REPLACEMENT("UTTypeDatabase", ios(8.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeSpreadsheet                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePresentation                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeDatabase                             API_AVAILABLE( ios(8.0), macos(10.4), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Messages, contacts, and calendar types
 /*
- *  kUTTypeVCard   *** DEPRECATED ***
+ *  kUTTypeVCard
  *
  *    VCard format
  *
@@ -1149,21 +1149,21 @@
  *    conforms to: public.text, public.contact
  *
  *
- *  kUTTypeToDoItem   *** DEPRECATED ***
+ *  kUTTypeToDoItem
  *
  *    to-do item
  *
  *    UTI: public.to-do-item
  *
  *
- *  kUTTypeCalendarEvent   *** DEPRECATED ***
+ *  kUTTypeCalendarEvent
  *
  *    calendar event
  *
  *    UTI: public.calendar-event
  *
  *
- *  kUTTypeEmailMessage   *** DEPRECATED ***
+ *  kUTTypeEmailMessage
  *
  *    e-mail message
  *
@@ -1171,14 +1171,14 @@
  *    conforms to: public.message
  *
  */
-extern const CFStringRef kUTTypeVCard                                API_DEPRECATED_WITH_REPLACEMENT("UTTypeVCard", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeToDoItem                             API_DEPRECATED_WITH_REPLACEMENT("UTTypeToDoItem", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeCalendarEvent                        API_DEPRECATED_WITH_REPLACEMENT("UTTypeCalendarEvent", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeEmailMessage                         API_DEPRECATED_WITH_REPLACEMENT("UTTypeEmailMessage", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeVCard                                API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeToDoItem                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeCalendarEvent                        API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeEmailMessage                         API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 #pragma mark - Internet locations
 /*
- *  kUTTypeInternetLocation   *** DEPRECATED ***
+ *  kUTTypeInternetLocation
  *
  *    base type for Apple Internet locations
  *
@@ -1186,12 +1186,12 @@
  *    conforms to: public.data
  *
  */
-extern const CFStringRef kUTTypeInternetLocation                     API_DEPRECATED_WITH_REPLACEMENT("UTTypeInternetLocation", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeInternetLocation                     API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 #pragma mark - Miscellaneous types
 /*
- *  kUTTypeInkText   *** DEPRECATED ***
+ *  kUTTypeInkText
  *
  *    Opaque InkText data
  *
@@ -1199,21 +1199,21 @@
  *    conforms to: public.data
  *
  *
- *  kUTTypeFont   *** DEPRECATED ***
+ *  kUTTypeFont
  *
  *    base type for fonts
  *
  *    UTI: public.font
  *
  *
- *  kUTTypeBookmark   *** DEPRECATED ***
+ *  kUTTypeBookmark
  *
  *    bookmark
  *
  *    UTI: public.bookmark
  *
  *
- *  kUTType3DContent   *** DEPRECATED ***
+ *  kUTType3DContent
  *
  *    base type for 3D content
  *
@@ -1221,7 +1221,7 @@
  *    conforms to: public.content
  *
  *
- *  kUTTypePKCS12   *** DEPRECATED ***
+ *  kUTTypePKCS12
  *
  *    PKCS#12 format
  *
@@ -1229,7 +1229,7 @@
  *    conforms to: public.data
  *
  *
- *  kUTTypeX509Certificate   *** DEPRECATED ***
+ *  kUTTypeX509Certificate
  *
  *    X.509 certificate format
  *
@@ -1237,7 +1237,7 @@
  *    conforms to: public.data
  *
  *
- *  kUTTypeElectronicPublication   *** DEPRECATED ***
+ *  kUTTypeElectronicPublication
  *
  *    ePub format
  *
@@ -1245,21 +1245,21 @@
  *    conforms to: public.data, public.composite-content
  *
  *
- *  kUTTypeLog   *** DEPRECATED ***
+ *  kUTTypeLog
  *
  *    console log
  *
  *    UTI: public.log
  *
  */
-extern const CFStringRef kUTTypeInkText                              API_DEPRECATED("The Ink framework is obsolete.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.4, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeFont                                 API_DEPRECATED_WITH_REPLACEMENT("UTTypeFont", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeBookmark                             API_DEPRECATED_WITH_REPLACEMENT("UTTypeBookmark", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTType3DContent                            API_DEPRECATED_WITH_REPLACEMENT("UTType3DContent", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypePKCS12                               API_DEPRECATED_WITH_REPLACEMENT("UTTypePKCS12", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeX509Certificate                      API_DEPRECATED_WITH_REPLACEMENT("UTTypeX509Certificate", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeElectronicPublication                API_DEPRECATED_WITH_REPLACEMENT("UTTypeEPUB", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
-extern const CFStringRef kUTTypeLog                                  API_DEPRECATED_WITH_REPLACEMENT("UTTypeLog", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTypeInkText                              API_AVAILABLE( ios(3.0), macos(10.4), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeFont                                 API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeBookmark                             API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTType3DContent                            API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypePKCS12                               API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeX509Certificate                      API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeElectronicPublication                API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
+extern const CFStringRef kUTTypeLog                                  API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTType.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTType.h	2020-08-21 13:22:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/LaunchServices.framework/Headers/UTType.h	2020-08-10 13:40:13.000000000 -0400
@@ -253,24 +253,24 @@
     equivalent tags.
 */
 /*
- *  kUTTagClassFilenameExtension   *** DEPRECATED ***
+ *  kUTTagClassFilenameExtension
  */
-extern const CFStringRef kUTTagClassFilenameExtension                API_DEPRECATED_WITH_REPLACEMENT("UTTagClassFilenameExtension", ios(3.0, API_TO_BE_DEPRECATED), macos(10.3, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTagClassFilenameExtension                API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
- *  kUTTagClassMIMEType   *** DEPRECATED ***
+ *  kUTTagClassMIMEType
  */
-extern const CFStringRef kUTTagClassMIMEType                         API_DEPRECATED_WITH_REPLACEMENT("UTTagClassMIMEType", ios(3.0, API_TO_BE_DEPRECATED), macos(10.3, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+extern const CFStringRef kUTTagClassMIMEType                         API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 /*
- *  kUTTagClassNSPboardType   *** DEPRECATED ***
+ *  kUTTagClassNSPboardType
  */
-extern const CFStringRef kUTTagClassNSPboardType                     API_DEPRECATED("NSPasteboard types are obsolete.", macos(10.3, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(ios, tvos, watchos);
+extern const CFStringRef kUTTagClassNSPboardType                     API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
- *  kUTTagClassOSType   *** DEPRECATED ***
+ *  kUTTagClassOSType
  */
-extern const CFStringRef kUTTagClassOSType                           API_DEPRECATED("HFS file types are obsolete.", macos(10.3, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(ios, tvos, watchos);
+extern const CFStringRef kUTTagClassOSType                           API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
- *  UTTypeCreatePreferredIdentifierForTag()   *** DEPRECATED ***
+ *  UTTypeCreatePreferredIdentifierForTag()
  *  
  *  Discussion:
  *    Creates a uniform type identifier for the type indicated by the
@@ -317,12 +317,12 @@
 UTTypeCreatePreferredIdentifierForTag(
   CFStringRef              inTagClass,
   CFStringRef              inTag,
-  __nullable CFStringRef   inConformingToUTI)                        API_DEPRECATED("Use the UTType class instead.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.3, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+  __nullable CFStringRef   inConformingToUTI)                        API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeCreateAllIdentifiersForTag()   *** DEPRECATED ***
+ *  UTTypeCreateAllIdentifiersForTag()
  *  
  *  Discussion:
  *    Creates an array of all uniform type identifiers indicated by the
@@ -363,12 +363,12 @@
 UTTypeCreateAllIdentifiersForTag(
   CFStringRef              inTagClass,
   CFStringRef              inTag,
-  __nullable CFStringRef   inConformingToUTI)                        API_DEPRECATED("Use the UTType class instead.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.3, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+  __nullable CFStringRef   inConformingToUTI)                        API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeCopyPreferredTagWithClass()   *** DEPRECATED ***
+ *  UTTypeCopyPreferredTagWithClass()
  *  
  *  Discussion:
  *    Returns the identified type's preferred tag with the specified
@@ -394,12 +394,12 @@
 extern __nullable CFStringRef
 UTTypeCopyPreferredTagWithClass(
   CFStringRef   inUTI,
-  CFStringRef   inTagClass)                                          API_DEPRECATED("Use the UTType class instead.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.3, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+  CFStringRef   inTagClass)                                          API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeCopyAllTagsWithClass()   *** DEPRECATED ***
+ *  UTTypeCopyAllTagsWithClass()
  *  
  *  Discussion:
  *    Returns each of the identified type's tags with the specified
@@ -419,12 +419,12 @@
 extern __nullable CFArrayRef
 UTTypeCopyAllTagsWithClass(
   CFStringRef   inUTI,
-  CFStringRef   inTagClass)                                          API_DEPRECATED("Use the UTType class instead.", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+  CFStringRef   inTagClass)                                          API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeEqual()   *** DEPRECATED ***
+ *  UTTypeEqual()
  *  
  *  Discussion:
  *    Compares two identified types for equality. Types are equal if
@@ -445,12 +445,12 @@
 extern Boolean 
 UTTypeEqual(
   CFStringRef   inUTI1,
-  CFStringRef   inUTI2)                                              API_DEPRECATED("Use -[UTType isEqual:] instead.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.3, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+  CFStringRef   inUTI2)                                              API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeConformsTo()   *** DEPRECATED ***
+ *  UTTypeConformsTo()
  *  
  *  Discussion:
  *    Tests for a conformance relationship between the two identified
@@ -471,12 +471,12 @@
 extern Boolean 
 UTTypeConformsTo(
   CFStringRef   inUTI,
-  CFStringRef   inConformsToUTI)                                     API_DEPRECATED("Use -[UTType conformsToType:] instead.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.3, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+  CFStringRef   inConformsToUTI)                                     API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeCopyDescription()   *** DEPRECATED ***
+ *  UTTypeCopyDescription()
  *  
  *  Discussion:
  *    Returns the localized, user-readable type description string
@@ -493,12 +493,12 @@
  *    a localized string, or NULL of no type description is available
  */
 extern __nullable CFStringRef
-UTTypeCopyDescription(CFStringRef inUTI)                             API_DEPRECATED("Use UTType.localizedDescription instead.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.3, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+UTTypeCopyDescription(CFStringRef inUTI)                             API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeIsDeclared()   *** DEPRECATED ***
+ *  UTTypeIsDeclared()
  *  
  *  Discussion:
  *    Returns whether or not the specified UTI has a declaration
@@ -514,12 +514,12 @@
  *    Whether or not the UTI is registered.
  */
 extern Boolean
-UTTypeIsDeclared(CFStringRef inUTI)                                  API_DEPRECATED("Use UTType.declared instead.", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+UTTypeIsDeclared(CFStringRef inUTI)                                  API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeIsDynamic()   *** DEPRECATED ***
+ *  UTTypeIsDynamic()
  *  
  *  Discussion:
  *    Returns whether or not the specified UTI is a dynamic UTI.
@@ -533,12 +533,12 @@
  *    Whether or not the UTI is dynamic.
  */
 extern Boolean
-UTTypeIsDynamic(CFStringRef inUTI)                                   API_DEPRECATED("Use UTType.dynamic instead.", ios(8.0, API_TO_BE_DEPRECATED), macos(10.10, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+UTTypeIsDynamic(CFStringRef inUTI)                                   API_AVAILABLE( ios(8.0), macos(10.10), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeCopyDeclaration()   *** DEPRECATED ***
+ *  UTTypeCopyDeclaration()
  *  
  *  Discussion:
  *    Returns the identified type's declaration dictionary, as it
@@ -558,12 +558,12 @@
  *    a tag declaration dictionary, or NULL if the type is not declared
  */
 extern __nullable CFDictionaryRef
-UTTypeCopyDeclaration(CFStringRef inUTI)                             API_DEPRECATED("Use the UTType class instead.", ios(3.0, API_TO_BE_DEPRECATED), macos(10.3, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED), watchos(1.0, API_TO_BE_DEPRECATED));
+UTTypeCopyDeclaration(CFStringRef inUTI)                             API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTTypeCopyDeclaringBundleURL()   *** DEPRECATED ***
+ *  UTTypeCopyDeclaringBundleURL()
  *  
  *  Discussion:
  *    Returns the URL of the bundle containing the type declaration of
@@ -581,12 +581,12 @@
  *    a URL, or NULL if the bundle cannot be located.
  */
 extern __nullable CFURLRef
-UTTypeCopyDeclaringBundleURL(CFStringRef inUTI)                      API_DEPRECATED("", ios(3.0, 14.0), macos(10.3, 11.0), tvos(9.0, 14.0), watchos(1.0, 7.0));
+UTTypeCopyDeclaringBundleURL(CFStringRef inUTI)                      API_AVAILABLE( ios(3.0), macos(10.3), tvos(9.0), watchos(1.0) );
 
 
 
 /*
- *  UTCreateStringForOSType()   *** DEPRECATED ***
+ *  UTCreateStringForOSType()
  *  
  *  Discussion:
  *    A helper function to canonically encode an OSType as a CFString
@@ -604,12 +604,12 @@
  *    a new CFString representing the OSType
  */
 extern CFStringRef
-UTCreateStringForOSType(OSType inOSType)                             API_DEPRECATED("HFS type codes are obsolete.", macos(10.3, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(ios, tvos, watchos);
+UTCreateStringForOSType(OSType inOSType)                             API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
 /*
- *  UTGetOSTypeFromString()   *** DEPRECATED ***
+ *  UTGetOSTypeFromString()
  *  
  *  Discussion:
  *    A helper function to canonically decode a string-encoded OSType
@@ -628,7 +628,7 @@
  *    a valid encoding of an OSType
  */
 extern OSType 
-UTGetOSTypeFromString(CFStringRef inString)                          API_DEPRECATED("HFS type codes are obsolete.", macos(10.3, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(ios, tvos, watchos);
+UTGetOSTypeFromString(CFStringRef inString)                          API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 

```