#CoreMedia.framework
https://github.com/xamarin/xamarin-macios/pull/6513

``` diff
diff -ruN /tmp/1499-6498/CoreMedia.framework/Headers/CMBlockBuffer.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h
--- /tmp/1499-6498/CoreMedia.framework/Headers/CMBlockBuffer.h	2019-07-02 15:23:57.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreMedia.framework/Headers/CMBlockBuffer.h	2019-06-25 07:39:14.000000000 -0400
@@ -77,6 +77,7 @@
 
 /*!
 	@typedef CMBlockBufferFlags
+	@discussion
 	Type used for parameters containing CMBlockBuffer feature and control flags
 */
 typedef uint32_t CMBlockBufferFlags API_AVAILABLE(macos(10.7), ios(4.0), tvos(9.0), watchos(6.0));
@@ -107,6 +108,7 @@
 
 /*!
 	@typedef CMBlockBufferRef
+	@discussion
 	A reference to a CMBlockBuffer, a CF object that adheres to retain/release semantics. When CFRelease() is performed
 	on the last reference to the CMBlockBuffer, any referenced BlockBuffers are released and eligible memory blocks are
 	deallocated. These operations are recursive, so one release could result in many follow on releses.
@@ -115,12 +117,18 @@
 
 /*!
 	@typedef CMBlockBufferCustomBlockSource
+	@discussion
 	Used with functions that accept a memory block allocator, this structure allows a client to provide a custom facility for
 	obtaining the memory block to be used in a CMBlockBuffer. The AllocateBlock function must be non-zero if the CMBlockBuffer code will
 	need to call for allocation (not required if a previously-obtained memory block is provided to the CMBlockBuffer API). The
 	FreeBlock() routine, if non-NULL, will be called once when the CMBlockBuffer is disposed. It will not be called if no memory block
 	is ever allocated or supplied. The refCon will be passed to both the AllocateBlock and FreeBlock() calls. The client is responsible for
 	its disposal (if any) during the FreeBlock() callback.
+	
+	Note that for 64-bit architectures, this struct contains misaligned function pointers.  
+	To avoid link-time issues, it is recommended that clients fill CMBlockBufferCustomBlockSource's function pointer fields 
+	by using assignment statements, rather than declaring them as global or static structs.
+	The functions that accept CMBlockBufferCustomBlockSource pointers copy the fields and do not require the struct to stay valid after they return.
 */
 typedef  struct {
 	uint32_t	version;

```