#UniformTypeIdentifiers.framework
https://github.com/dotnet/macios/pull/26029

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTCoreTypes.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTCoreTypes.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTCoreTypes.h	2026-04-18 22:52:59
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTCoreTypes.h	2026-05-23 01:55:56
@@ -479,6 +479,16 @@
 UT_EXPORT UTType *const UTTypeJSON NS_REFINED_FOR_SWIFT;
 
 /**
+     \brief Markdown data
+
+     UTI: net.daringfireball.markdown
+
+     conforms to: public.utf8-plain-text
+ */
+UT_EXPORT UTType *const UTTypeMarkdown NS_REFINED_FOR_SWIFT
+API_AVAILABLE(macos(27.0), macCatalyst(27.0), ios(27.0), watchos(27.0), tvos(27.0), visionos(27.0));
+
+/**
 	\brief A base type for property lists.
 
 	UTI: com.apple.property-list
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTType.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTType.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTType.h	2026-04-18 22:01:16
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UniformTypeIdentifiers.framework/Headers/UTType.h	2026-05-23 01:06:38
@@ -44,6 +44,39 @@
 + (nullable instancetype)typeWithIdentifier:(NSString *)identifier;
 
 /**
+	\brief Create a type given a type identifier, optionally allowing identifiers that do not have an
+		active declaration on the current system.
+
+	When `allowUndeclared` is `YES`, this initializer can be used to obtain a type
+	object that keeps the "identity" of the input identifier even if no type with that
+	identifier is (currently) known to the system. In that case, the type is neither dynamic
+	nor declared, and has no conformances or tags (or any other properties).
+
+	If a type with the input identifier is known to the system, or if the input identifier is in
+	the dynamic namespace, it returns the same type object that \c typeWithIdentifier: would
+	return.
+	
+	If `allowUndeclared` is `NO`, this initializer behaves identically to \c typeWithIdentifier:
+	given the same identifier.
+
+	One may use this, for instance, to create a concrete type object using an identifier that may
+	have been obtained from another system, and round-trip it through a subsystem without losing
+	the identity of the type.
+ 
+	If the input \c identifier is not a valid Uniform Type Identifier, the method returns \c nil .
+	See https://developer.apple.com/library/archive/documentation/FileManagement/Conceptual/understanding_utis/understand_utis_conc/understand_utis_conc.html#//apple_ref/doc/uid/TP40001319-CH202-SW2
+
+	\param identifier The type identifier.
+		
+	\param allowUndeclared Whether to return an object if no type with the provided identifier
+		is known to the system.
+
+	\result A type object, or \c nil if the input \c identifier was not a Uniform Type Identifier.
+ */
++ (nullable instancetype)typeWithIdentifier:(NSString *)identifier allowUndeclared:(BOOL)allowUndeclared
+API_AVAILABLE(macos(27.0), ios(27.0), watchos(27.0), tvos(27.0), visionos(27.0));
+
+/**
 	\brief Create a type given a filename extension that conforms to
 		\c UTTypeData.
 

```