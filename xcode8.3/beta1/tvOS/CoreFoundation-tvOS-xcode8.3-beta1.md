#CoreFoundation.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFCharacterSet.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFCharacterSet.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFCharacterSet.h	2016-09-12 22:35:53.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreFoundation.framework/Headers/CFCharacterSet.h	2017-01-17 01:09:48.000000000 -0500
@@ -195,7 +195,7 @@
 /*!
 	@function CFCharacterSetCreateMutable
 	Creates a new empty mutable character set.
-	@param allocator The CFAllocator which should be used to allocate
+	@param alloc The CFAllocator which should be used to allocate
 		memory for the array and its storage for values. This
 		parameter may be NULL in which case the current default
 		CFAllocator is used. If this reference is not a valid
@@ -208,7 +208,7 @@
 /*!
 	@function CFCharacterSetCreateCopy
 	Creates a new character set with the values from the given character set.  This function tries to compact the backing store where applicable.
-	@param allocator The CFAllocator which should be used to allocate
+	@param alloc The CFAllocator which should be used to allocate
 		memory for the array and its storage for values. This
 		parameter may be NULL in which case the current default
 		CFAllocator is used. If this reference is not a valid
@@ -224,7 +224,7 @@
 /*!
 	@function CFCharacterSetCreateMutableCopy
 	Creates a new mutable character set with the values from the given character set.
-	@param allocator The CFAllocator which should be used to allocate
+	@param alloc The CFAllocator which should be used to allocate
 		memory for the array and its storage for values. This
 		parameter may be NULL in which case the current default
 		CFAllocator is used. If this reference is not a valid
@@ -265,7 +265,7 @@
 /*!
 	@function CFCharacterSetCreateBitmapRepresentation
 	Creates a new immutable data with the bitmap representation from the given character set.
-	@param allocator The CFAllocator which should be used to allocate
+	@param alloc The CFAllocator which should be used to allocate
 		memory for the array and its storage for values. This
 		parameter may be NULL in which case the current default
 		CFAllocator is used. If this reference is not a valid

```