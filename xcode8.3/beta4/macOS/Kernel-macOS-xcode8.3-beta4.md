#Kernel.framework

``` diff
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/task.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/task.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/task.h	2017-02-11 13:04:32.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/task.h	2017-02-22 02:38:18.000000000 -0500
@@ -126,6 +126,9 @@
 extern void		task_name_deallocate(
 					task_name_t		task_name);
 
+extern void		task_inspect_deallocate(
+					task_inspect_t		task_inspect);
+
 extern void		task_suspension_token_deallocate(
 					task_suspension_token_t	token);
 __END_DECLS
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_port.defs /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_port.defs
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_port.defs	2017-02-11 13:04:43.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_port.defs	2017-02-22 02:38:29.000000000 -0500
@@ -245,7 +245,7 @@
  */
 
 routine mach_port_get_set_status(
-		task		: ipc_space_t;
+		task		: ipc_space_inspect_t;
 		name		: mach_port_name_t;
 	out	members		: mach_port_name_array_t);
 
@@ -351,7 +351,7 @@
  */
 
 routine mach_port_get_attributes(
-		task		: ipc_space_t;
+		task		: ipc_space_inspect_t;
 		name		: mach_port_name_t;
 		flavor		: mach_port_flavor_t;
 	out	port_info_out	: mach_port_info_t, CountInOut);
@@ -422,7 +422,7 @@
  *      Otherwise, KERN_FAILURE is returned.
  */
 routine mach_port_space_info(
-		task		: ipc_space_t;
+		task		: ipc_space_inspect_t;
 	out	space_info	: ipc_info_space_t;
 	out	table_info	: ipc_info_name_array_t;
 	out	tree_info	: ipc_info_tree_name_array_t);
@@ -449,7 +449,7 @@
  *	mach_port_kernel_object64() call (see below).
  */
 routine	mach_port_kernel_object(
-		task		: ipc_space_t;
+		task		: ipc_space_inspect_t;
 		name		: mach_port_name_t;
 	out	object_type	: unsigned;
 	out	object_addr	: unsigned);
@@ -500,7 +500,7 @@
  */
 
 routine mach_port_get_context(
-		task		: ipc_space_t;
+		task		: ipc_space_inspect_t;
 		name		: mach_port_name_t;
 #ifdef LIBSYSCALL_INTERFACE
 	out context		: mach_port_context_t
@@ -531,7 +531,7 @@
  *      Otherwise, KERN_FAILURE is returned.
  */
 routine	mach_port_kobject(
-		task		: ipc_space_t;
+		task		: ipc_space_inspect_t;
 		name		: mach_port_name_t;
 	out	object_type	: natural_t;
 	out	object_addr	: mach_vm_address_t);
@@ -605,7 +605,7 @@
  *      Otherwise, KERN_FAILURE is returned.
  */
 routine mach_port_space_basic_info(
-		task		: ipc_space_t;
+		task		: ipc_space_inspect_t;
 	out	basic_info	: ipc_info_space_basic_t);
 
 /* vim: set ft=c : */
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_port.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_port.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_port.h	2017-02-11 13:04:45.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_port.h	2017-02-22 02:38:31.000000000 -0500
@@ -224,7 +224,7 @@
 #endif	/* mig_external */
 kern_return_t mach_port_get_set_status
 (
-	ipc_space_t task,
+	ipc_space_inspect_t task,
 	mach_port_name_t name,
 	mach_port_name_array_t *members,
 	mach_msg_type_number_t *membersCnt
@@ -310,7 +310,7 @@
 #endif	/* mig_external */
 kern_return_t mach_port_get_attributes
 (
-	ipc_space_t task,
+	ipc_space_inspect_t task,
 	mach_port_name_t name,
 	mach_port_flavor_t flavor,
 	mach_port_info_t port_info_out,
@@ -394,7 +394,7 @@
 #endif	/* mig_external */
 kern_return_t mach_port_space_info
 (
-	ipc_space_t task,
+	ipc_space_inspect_t task,
 	ipc_info_space_t *space_info,
 	ipc_info_name_array_t *table_info,
 	mach_msg_type_number_t *table_infoCnt,
@@ -424,7 +424,7 @@
 #endif	/* mig_external */
 kern_return_t mach_port_kernel_object
 (
-	ipc_space_t task,
+	ipc_space_inspect_t task,
 	mach_port_name_t name,
 	unsigned *object_type,
 	unsigned *object_addr
@@ -464,7 +464,7 @@
 #endif	/* mig_external */
 kern_return_t mach_port_get_context
 (
-	ipc_space_t task,
+	ipc_space_inspect_t task,
 	mach_port_name_t name,
 	mach_vm_address_t *context
 );
@@ -490,7 +490,7 @@
 #endif	/* mig_external */
 kern_return_t mach_port_kobject
 (
-	ipc_space_t task,
+	ipc_space_inspect_t task,
 	mach_port_name_t name,
 	natural_t *object_type,
 	mach_vm_address_t *object_addr
@@ -559,7 +559,7 @@
 #endif	/* mig_external */
 kern_return_t mach_port_space_basic_info
 (
-	ipc_space_t task,
+	ipc_space_inspect_t task,
 	ipc_info_space_basic_t *basic_info
 );
 
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_types.defs /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_types.defs
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_types.defs	2017-02-11 13:04:42.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_types.defs	2017-02-22 02:38:28.000000000 -0500
@@ -120,6 +120,14 @@
 #endif	/* KERNEL_SERVER */
 		;
 
+type task_inspect_t = mach_port_t
+#if	KERNEL_SERVER
+		intran: task_inspect_t convert_port_to_task_inspect(mach_port_t)
+		outtran: mach_port_t convert_task_inspect_to_port(task_inspect_t)
+		destructor: task_inspect_deallocate(task_inspect_t)
+#endif	/* KERNEL_SERVER */
+		;
+
 type thread_t = mach_port_t
 #if	KERNEL_SERVER
 		intran: thread_t convert_port_to_thread(mach_port_t)
@@ -128,6 +136,14 @@
 #endif	/* KERNEL_SERVER */
 		;
 
+type thread_inspect_t = mach_port_t
+#if	KERNEL_SERVER
+		intran: thread_inspect_t convert_port_to_thread_inspect(mach_port_t)
+		outtran: mach_port_t convert_thread_inspect_to_port(thread_inspect_t)
+		destructor: thread_inspect_deallocate(thread_inspect_t)
+#endif	/* KERNEL_SERVER */
+		;
+
 type thread_act_t = mach_port_t
 #if	KERNEL_SERVER
 		intran: thread_act_t convert_port_to_thread(mach_port_t)
@@ -180,6 +196,13 @@
 #endif	/* KERNEL_SERVER */
 		;
 
+type ipc_space_inspect_t = mach_port_t
+#if	KERNEL_SERVER
+		intran: ipc_space_inspect_t convert_port_to_space_inspect(mach_port_t)
+		destructor: space_inspect_deallocate(ipc_space_inspect_t)
+#endif	/* KERNEL_SERVER */
+		;
+
 type vm_prot_t = int;
 type vm_inherit_t = int;
 type vm_purgable_t = int;
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_types.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_types.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_types.h	2017-02-11 13:04:39.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_types.h	2017-02-22 02:38:24.000000000 -0500
@@ -116,9 +116,9 @@
  * If we are in the kernel, then pick up the kernel definitions for
  * the basic mach types.
  */
-typedef struct task			*task_t, *task_name_t, *task_suspension_token_t;
-typedef struct thread		*thread_t, *thread_act_t;
-typedef struct ipc_space		*ipc_space_t;
+typedef struct task			*task_t, *task_name_t, *task_inspect_t, *task_suspension_token_t;
+typedef struct thread		*thread_t, *thread_act_t, *thread_inspect_t;
+typedef struct ipc_space		*ipc_space_t, *ipc_space_inspect_t;
 typedef struct coalition		*coalition_t;
 typedef struct host			*host_t;
 typedef struct host			*host_priv_t;
@@ -224,10 +224,13 @@
 
 #define TASK_NULL		((task_t) 0)
 #define TASK_NAME_NULL		((task_name_t) 0)
+#define TASK_INSPECT_NULL		((task_inspect_t) 0)
 #define THREAD_NULL		((thread_t) 0)
+#define THREAD_INSPECT_NULL	((thread_inspect_t)0)
 #define TID_NULL		((uint64_t) 0)
 #define THR_ACT_NULL 		((thread_act_t) 0)
 #define IPC_SPACE_NULL		((ipc_space_t) 0)
+#define IPC_SPACE_INSPECT_NULL	((ipc_space_inspect_t) 0)
 #define COALITION_NULL		((coalition_t) 0)
 #define HOST_NULL		((host_t) 0)
 #define HOST_PRIV_NULL		((host_priv_t)0)
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.defs /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.defs
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.defs	2017-02-11 13:04:44.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.defs	2017-02-22 02:38:30.000000000 -0500
@@ -95,7 +95,7 @@
  *	Returns the set of threads belonging to the target task.
  */
 routine task_threads(
-		target_task	: task_t;
+		target_task	: task_inspect_t;
 	out	act_list	: thread_act_array_t);
 
 /*
@@ -154,7 +154,7 @@
  *	associated with the target task.
  */
 routine task_get_special_port(
-		task		: task_t;
+		task		: task_inspect_t;
 		which_port	: int;
 	out	special_port	: mach_port_t);
 
@@ -217,7 +217,7 @@
  * Lookup some of the old exception handlers for a task
  */
 routine	task_get_exception_ports(
-		task		: task_t;
+		task		: task_inspect_t;
 		exception_mask	: exception_mask_t;
 	  out	masks		: exception_mask_array_t;
 	  out	old_handlers	: exception_handler_array_t, SameCount;
@@ -469,7 +469,7 @@
         dyld_images     :dyld_kernel_image_info_array_t);
 
 routine task_get_dyld_image_infos(
-        task            :task_t;
+        task            :task_inspect_t;
     out dyld_images     :dyld_kernel_image_info_array_t);
 
 routine task_register_dyld_shared_cache_image_info(
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.h	2017-02-11 13:04:45.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/task.h	2017-02-22 02:38:32.000000000 -0500
@@ -100,7 +100,7 @@
 #endif	/* mig_external */
 kern_return_t task_threads
 (
-	task_t target_task,
+	task_inspect_t target_task,
 	thread_act_array_t *act_list,
 	mach_msg_type_number_t *act_listCnt
 );
@@ -189,7 +189,7 @@
 #endif	/* mig_external */
 kern_return_t task_get_special_port
 (
-	task_t task,
+	task_inspect_t task,
 	int which_port,
 	mach_port_t *special_port
 );
@@ -257,7 +257,7 @@
 #endif	/* mig_external */
 kern_return_t task_get_exception_ports
 (
-	task_t task,
+	task_inspect_t task,
 	exception_mask_t exception_mask,
 	exception_mask_array_t masks,
 	mach_msg_type_number_t *masksCnt,
@@ -693,7 +693,7 @@
 #endif	/* mig_external */
 kern_return_t task_get_dyld_image_infos
 (
-	task_t task,
+	task_inspect_t task,
 	dyld_kernel_image_info_array_t *dyld_images,
 	mach_msg_type_number_t *dyld_imagesCnt
 );
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.defs /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.defs
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.defs	2017-02-11 13:04:44.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.defs	2017-02-22 02:38:30.000000000 -0500
@@ -213,7 +213,7 @@
  *      Returns information about the target thread.
  */
 routine thread_info(
-                target_act      : thread_act_t;
+                target_act      : thread_inspect_t;
                 flavor          : thread_flavor_t;
         out     thread_info_out : thread_info_t, CountInOut);
 
@@ -231,7 +231,7 @@
  * Lookup some of the old exception handlers for a thread
  */
 routine		thread_get_exception_ports(
-			thread		: thread_act_t;
+			thread		: thread_inspect_t;
 			exception_mask	: exception_mask_t;
 		  out	masks		: exception_mask_array_t;
 		  out	old_handlers	: exception_handler_array_t, SameCount;
@@ -274,7 +274,7 @@
 	policy_info		: thread_policy_t);
 
 routine thread_policy_get(
-	thread			: thread_act_t;
+	thread			: thread_inspect_t;
 	flavor			: thread_policy_flavor_t;
 out	policy_info		: thread_policy_t, CountInOut;
 inout	get_default		: boolean_t);
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.h	2017-02-11 13:04:45.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/thread_act.h	2017-02-22 02:38:32.000000000 -0500
@@ -221,7 +221,7 @@
 #endif	/* mig_external */
 kern_return_t thread_info
 (
-	thread_act_t target_act,
+	thread_inspect_t target_act,
 	thread_flavor_t flavor,
 	thread_info_t thread_info_out,
 	mach_msg_type_number_t *thread_info_outCnt
@@ -250,7 +250,7 @@
 #endif	/* mig_external */
 kern_return_t thread_get_exception_ports
 (
-	thread_act_t thread,
+	thread_inspect_t thread,
 	exception_mask_t exception_mask,
 	exception_mask_array_t masks,
 	mach_msg_type_number_t *masksCnt,
@@ -316,7 +316,7 @@
 #endif	/* mig_external */
 kern_return_t thread_policy_get
 (
-	thread_act_t thread,
+	thread_inspect_t thread,
 	thread_policy_flavor_t flavor,
 	thread_policy_t policy_info,
 	mach_msg_type_number_t *policy_infoCnt,
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/fcntl.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/fcntl.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/fcntl.h	2017-02-11 13:05:06.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/fcntl.h	2017-02-22 02:38:53.000000000 -0500
@@ -301,6 +301,8 @@
 
 #define F_PUNCHHOLE	99		/* Deallocate a range of the file */
 
+#define F_TRIM_ACTIVE_FILE	100 /* Trim an active file */
+
 // FS-specific fcntl()'s numbers begin at 0x00010000 and go up
 #define FCNTL_FS_SPECIFIC_BASE  0x00010000
 
@@ -511,6 +513,12 @@
 	off_t fp_length; /* IN: size of the region */
 } fpunchhole_t;
 
+/* factive_file_trim_t used by F_TRIM_ACTIVE_FILE */
+typedef struct ftrimactivefile {
+	off_t fta_offset;  /* IN: start of the region */
+	off_t fta_length; /* IN: size of the region */
+} ftrimactivefile_t;
+
 /* fbootstraptransfer_t used by F_READBOOTSTRAP and F_WRITEBOOTSTRAP commands */
 
 typedef struct fbootstraptransfer {
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-02-11 13:05:11.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-02-22 02:38:57.000000000 -0500
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.50.208/bsd/kern/syscalls.master
+ * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.51.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSCALL_H_
diff -ruN /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h
--- /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-02-11 13:05:11.000000000 -0500
+++ /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-02-22 02:38:57.000000000 -0500
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.50.208/bsd/kern/syscalls.master
+ * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.51.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSPROTO_H_

```