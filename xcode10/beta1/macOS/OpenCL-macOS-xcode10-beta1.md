#OpenCL.framework
## Chris H

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl.h	2018-02-25 22:24:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl.h	2018-05-15 13:14:05.000000000 -0700
@@ -570,14 +570,14 @@
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetPlatformIDs(cl_uint          /* num_entries */,
                  cl_platform_id * /* platforms */,
-                 cl_uint *        /* num_platforms */) CL_API_SUFFIX__VERSION_1_0;
+                 cl_uint *        /* num_platforms */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL 
 clGetPlatformInfo(cl_platform_id   /* platform */, 
                   cl_platform_info /* param_name */,
                   size_t           /* param_value_size */, 
                   void *           /* param_value */,
-                  size_t *         /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                  size_t *         /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 /* Device APIs */
 extern CL_API_ENTRY cl_int CL_API_CALL
@@ -585,27 +585,27 @@
                cl_device_type   /* device_type */, 
                cl_uint          /* num_entries */, 
                cl_device_id *   /* devices */, 
-               cl_uint *        /* num_devices */) CL_API_SUFFIX__VERSION_1_0;
+               cl_uint *        /* num_devices */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetDeviceInfo(cl_device_id    /* device */,
                 cl_device_info  /* param_name */, 
                 size_t          /* param_value_size */, 
                 void *          /* param_value */,
-                size_t *        /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                size_t *        /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
     
 extern CL_API_ENTRY cl_int CL_API_CALL
 clCreateSubDevices(cl_device_id                         /* in_device */,
                    const cl_device_partition_property * /* properties */,
                    cl_uint                              /* num_devices */,
                    cl_device_id *                       /* out_devices */,
-                   cl_uint *                            /* num_devices_ret */) CL_API_SUFFIX__VERSION_1_2;
+                   cl_uint *                            /* num_devices_ret */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clRetainDevice(cl_device_id /* device */) CL_API_SUFFIX__VERSION_1_2;
+clRetainDevice(cl_device_id /* device */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
     
 extern CL_API_ENTRY cl_int CL_API_CALL
-clReleaseDevice(cl_device_id /* device */) CL_API_SUFFIX__VERSION_1_2;
+clReleaseDevice(cl_device_id /* device */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
     
 /* Context APIs  */
 extern CL_API_ENTRY cl_context CL_API_CALL
@@ -614,47 +614,47 @@
                 const cl_device_id *    /* devices */,
                 void (CL_CALLBACK * /* pfn_notify */)(const char *, const void *, size_t, void *),
                 void *                  /* user_data */,
-                cl_int *                /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                cl_int *                /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_context CL_API_CALL
 clCreateContextFromType(const cl_context_properties * /* properties */,
                         cl_device_type          /* device_type */,
                         void (CL_CALLBACK *     /* pfn_notify*/ )(const char *, const void *, size_t, void *),
                         void *                  /* user_data */,
-                        cl_int *                /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                        cl_int *                /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clRetainContext(cl_context /* context */) CL_API_SUFFIX__VERSION_1_0;
+clRetainContext(cl_context /* context */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clReleaseContext(cl_context /* context */) CL_API_SUFFIX__VERSION_1_0;
+clReleaseContext(cl_context /* context */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetContextInfo(cl_context         /* context */, 
                  cl_context_info    /* param_name */, 
                  size_t             /* param_value_size */, 
                  void *             /* param_value */, 
-                 size_t *           /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                 size_t *           /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 /* Command Queue APIs */
 extern CL_API_ENTRY cl_command_queue CL_API_CALL
 clCreateCommandQueue(cl_context                     /* context */, 
                      cl_device_id                   /* device */, 
                      cl_command_queue_properties    /* properties */,
-                     cl_int *                       /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                     cl_int *                       /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clRetainCommandQueue(cl_command_queue /* command_queue */) CL_API_SUFFIX__VERSION_1_0;
+clRetainCommandQueue(cl_command_queue /* command_queue */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clReleaseCommandQueue(cl_command_queue /* command_queue */) CL_API_SUFFIX__VERSION_1_0;
+clReleaseCommandQueue(cl_command_queue /* command_queue */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetCommandQueueInfo(cl_command_queue      /* command_queue */,
                       cl_command_queue_info /* param_name */,
                       size_t                /* param_value_size */,
                       void *                /* param_value */,
-                      size_t *              /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                      size_t *              /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 /* Memory Object APIs */
 extern CL_API_ENTRY cl_mem CL_API_CALL
@@ -662,14 +662,14 @@
                cl_mem_flags /* flags */,
                size_t       /* size */,
                void *       /* host_ptr */,
-               cl_int *     /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+               cl_int *     /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_mem CL_API_CALL
 clCreateSubBuffer(cl_mem                   /* buffer */,
                   cl_mem_flags             /* flags */,
                   cl_buffer_create_type    /* buffer_create_type */,
                   const void *             /* buffer_create_info */,
-                  cl_int *                 /* errcode_ret */) CL_API_SUFFIX__VERSION_1_1;
+                  cl_int *                 /* errcode_ret */) CL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern CL_API_ENTRY cl_mem CL_API_CALL
 clCreateImage(cl_context              /* context */,
@@ -677,13 +677,13 @@
               const cl_image_format * /* image_format */,
               const cl_image_desc *   /* image_desc */, 
               void *                  /* host_ptr */,
-              cl_int *                /* errcode_ret */) CL_API_SUFFIX__VERSION_1_2;
+              cl_int *                /* errcode_ret */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
                         
 extern CL_API_ENTRY cl_int CL_API_CALL
-clRetainMemObject(cl_mem /* memobj */) CL_API_SUFFIX__VERSION_1_0;
+clRetainMemObject(cl_mem /* memobj */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clReleaseMemObject(cl_mem /* memobj */) CL_API_SUFFIX__VERSION_1_0;
+clReleaseMemObject(cl_mem /* memobj */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetSupportedImageFormats(cl_context           /* context */,
@@ -691,26 +691,26 @@
                            cl_mem_object_type   /* image_type */,
                            cl_uint              /* num_entries */,
                            cl_image_format *    /* image_formats */,
-                           cl_uint *            /* num_image_formats */) CL_API_SUFFIX__VERSION_1_0;
+                           cl_uint *            /* num_image_formats */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
                                     
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetMemObjectInfo(cl_mem           /* memobj */,
                    cl_mem_info      /* param_name */, 
                    size_t           /* param_value_size */,
                    void *           /* param_value */,
-                   size_t *         /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                   size_t *         /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetImageInfo(cl_mem           /* image */,
                cl_image_info    /* param_name */, 
                size_t           /* param_value_size */,
                void *           /* param_value */,
-               size_t *         /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+               size_t *         /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clSetMemObjectDestructorCallback(  cl_mem /* memobj */, 
                                     void (CL_CALLBACK * /*pfn_notify*/)( cl_mem /* memobj */, void* /*user_data*/), 
-                                    void * /*user_data */ )             CL_API_SUFFIX__VERSION_1_1;  
+                                    void * /*user_data */ )             CL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);  
 
 /* Sampler APIs */
 extern CL_API_ENTRY cl_sampler CL_API_CALL
@@ -718,19 +718,19 @@
                 cl_bool             /* normalized_coords */, 
                 cl_addressing_mode  /* addressing_mode */, 
                 cl_filter_mode      /* filter_mode */,
-                cl_int *            /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                cl_int *            /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 extern CL_API_ENTRY cl_int CL_API_CALL
-clRetainSampler(cl_sampler /* sampler */) CL_API_SUFFIX__VERSION_1_0;
+clRetainSampler(cl_sampler /* sampler */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clReleaseSampler(cl_sampler /* sampler */) CL_API_SUFFIX__VERSION_1_0;
+clReleaseSampler(cl_sampler /* sampler */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetSamplerInfo(cl_sampler         /* sampler */,
                  cl_sampler_info    /* param_name */,
                  size_t             /* param_value_size */,
                  void *             /* param_value */,
-                 size_t *           /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                 size_t *           /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
                             
 /* Program Object APIs  */
 extern CL_API_ENTRY cl_program CL_API_CALL
@@ -738,7 +738,7 @@
                           cl_uint           /* count */,
                           const char **     /* strings */,
                           const size_t *    /* lengths */,
-                          cl_int *          /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                          cl_int *          /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_program CL_API_CALL
 clCreateProgramWithBinary(cl_context                     /* context */,
@@ -747,20 +747,20 @@
                           const size_t *                 /* lengths */,
                           const unsigned char **         /* binaries */,
                           cl_int *                       /* binary_status */,
-                          cl_int *                       /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                          cl_int *                       /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_program CL_API_CALL
 clCreateProgramWithBuiltInKernels(cl_context            /* context */,
                                   cl_uint               /* num_devices */,
                                   const cl_device_id *  /* device_list */,
                                   const char *          /* kernel_names */,
-                                  cl_int *              /* errcode_ret */) CL_API_SUFFIX__VERSION_1_2;
+                                  cl_int *              /* errcode_ret */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clRetainProgram(cl_program /* program */) CL_API_SUFFIX__VERSION_1_0;
+clRetainProgram(cl_program /* program */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clReleaseProgram(cl_program /* program */) CL_API_SUFFIX__VERSION_1_0;
+clReleaseProgram(cl_program /* program */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clBuildProgram(cl_program           /* program */,
@@ -768,7 +768,7 @@
                const cl_device_id * /* device_list */,
                const char *         /* options */, 
                void (CL_CALLBACK *  /* pfn_notify */)(cl_program /* program */, void * /* user_data */),
-               void *               /* user_data */) CL_API_SUFFIX__VERSION_1_0;
+               void *               /* user_data */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clCompileProgram(cl_program           /* program */,
@@ -779,7 +779,7 @@
                  const cl_program *   /* input_headers */,
                  const char **        /* header_include_names */,
                  void (CL_CALLBACK *  /* pfn_notify */)(cl_program /* program */, void * /* user_data */),
-                 void *               /* user_data */) CL_API_SUFFIX__VERSION_1_2;
+                 void *               /* user_data */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 extern CL_API_ENTRY cl_program CL_API_CALL
 clLinkProgram(cl_context           /* context */,
@@ -790,18 +790,18 @@
               const cl_program *   /* input_programs */,
               void (CL_CALLBACK *  /* pfn_notify */)(cl_program /* program */, void * /* user_data */),
               void *               /* user_data */,
-              cl_int *             /* errcode_ret */ ) CL_API_SUFFIX__VERSION_1_2;
+              cl_int *             /* errcode_ret */ ) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clUnloadPlatformCompiler(cl_platform_id /* platform */) CL_API_SUFFIX__VERSION_1_2;
+clUnloadPlatformCompiler(cl_platform_id /* platform */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetProgramInfo(cl_program         /* program */,
                  cl_program_info    /* param_name */,
                  size_t             /* param_value_size */,
                  void *             /* param_value */,
-                 size_t *           /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                 size_t *           /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetProgramBuildInfo(cl_program            /* program */,
@@ -809,38 +809,38 @@
                       cl_program_build_info /* param_name */,
                       size_t                /* param_value_size */,
                       void *                /* param_value */,
-                      size_t *              /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                      size_t *              /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
                             
 /* Kernel Object APIs */
 extern CL_API_ENTRY cl_kernel CL_API_CALL
 clCreateKernel(cl_program      /* program */,
                const char *    /* kernel_name */,
-               cl_int *        /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+               cl_int *        /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clCreateKernelsInProgram(cl_program     /* program */,
                          cl_uint        /* num_kernels */,
                          cl_kernel *    /* kernels */,
-                         cl_uint *      /* num_kernels_ret */) CL_API_SUFFIX__VERSION_1_0;
+                         cl_uint *      /* num_kernels_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clRetainKernel(cl_kernel    /* kernel */) CL_API_SUFFIX__VERSION_1_0;
+clRetainKernel(cl_kernel    /* kernel */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clReleaseKernel(cl_kernel   /* kernel */) CL_API_SUFFIX__VERSION_1_0;
+clReleaseKernel(cl_kernel   /* kernel */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clSetKernelArg(cl_kernel    /* kernel */,
                cl_uint      /* arg_index */,
                size_t       /* arg_size */,
-               const void * /* arg_value */) CL_API_SUFFIX__VERSION_1_0;
+               const void * /* arg_value */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetKernelInfo(cl_kernel       /* kernel */,
                 cl_kernel_info  /* param_name */,
                 size_t          /* param_value_size */,
                 void *          /* param_value */,
-                size_t *        /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                size_t *        /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetKernelArgInfo(cl_kernel       /* kernel */,
@@ -848,7 +848,7 @@
                    cl_kernel_arg_info  /* param_name */,
                    size_t          /* param_value_size */,
                    void *          /* param_value */,
-                   size_t *        /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_2;
+                   size_t *        /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetKernelWorkGroupInfo(cl_kernel                  /* kernel */,
@@ -856,39 +856,39 @@
                          cl_kernel_work_group_info  /* param_name */,
                          size_t                     /* param_value_size */,
                          void *                     /* param_value */,
-                         size_t *                   /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                         size_t *                   /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 /* Event Object APIs */
 extern CL_API_ENTRY cl_int CL_API_CALL
 clWaitForEvents(cl_uint             /* num_events */,
-                const cl_event *    /* event_list */) CL_API_SUFFIX__VERSION_1_0;
+                const cl_event *    /* event_list */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetEventInfo(cl_event         /* event */,
                cl_event_info    /* param_name */,
                size_t           /* param_value_size */,
                void *           /* param_value */,
-               size_t *         /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+               size_t *         /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
                             
 extern CL_API_ENTRY cl_event CL_API_CALL
 clCreateUserEvent(cl_context    /* context */,
-                  cl_int *      /* errcode_ret */) CL_API_SUFFIX__VERSION_1_1;               
+                  cl_int *      /* errcode_ret */) CL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);               
                             
 extern CL_API_ENTRY cl_int CL_API_CALL
-clRetainEvent(cl_event /* event */) CL_API_SUFFIX__VERSION_1_0;
+clRetainEvent(cl_event /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clReleaseEvent(cl_event /* event */) CL_API_SUFFIX__VERSION_1_0;
+clReleaseEvent(cl_event /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clSetUserEventStatus(cl_event   /* event */,
-                     cl_int     /* execution_status */) CL_API_SUFFIX__VERSION_1_1;
+                     cl_int     /* execution_status */) CL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
                      
 extern CL_API_ENTRY cl_int CL_API_CALL
 clSetEventCallback( cl_event    /* event */,
                     cl_int      /* command_exec_callback_type */,
                     void (CL_CALLBACK * /* pfn_notify */)(cl_event, cl_int, void *),
-                    void *      /* user_data */) CL_API_SUFFIX__VERSION_1_1;
+                    void *      /* user_data */) CL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 /* Profiling APIs */
 extern CL_API_ENTRY cl_int CL_API_CALL
@@ -896,14 +896,14 @@
                         cl_profiling_info   /* param_name */,
                         size_t              /* param_value_size */,
                         void *              /* param_value */,
-                        size_t *            /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                        size_t *            /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
                                 
 /* Flush and Finish APIs */
 extern CL_API_ENTRY cl_int CL_API_CALL
-clFlush(cl_command_queue /* command_queue */) CL_API_SUFFIX__VERSION_1_0;
+clFlush(cl_command_queue /* command_queue */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
-clFinish(cl_command_queue /* command_queue */) CL_API_SUFFIX__VERSION_1_0;
+clFinish(cl_command_queue /* command_queue */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 /* Enqueued Commands APIs */
 extern CL_API_ENTRY cl_int CL_API_CALL
@@ -915,7 +915,7 @@
                     void *              /* ptr */,
                     cl_uint             /* num_events_in_wait_list */,
                     const cl_event *    /* event_wait_list */,
-                    cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_0;
+                    cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
                             
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueReadBufferRect(cl_command_queue    /* command_queue */,
@@ -931,7 +931,7 @@
                         void *              /* ptr */,
                         cl_uint             /* num_events_in_wait_list */,
                         const cl_event *    /* event_wait_list */,
-                        cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_1;
+                        cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
                             
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueWriteBuffer(cl_command_queue   /* command_queue */, 
@@ -942,7 +942,7 @@
                      const void *       /* ptr */, 
                      cl_uint            /* num_events_in_wait_list */, 
                      const cl_event *   /* event_wait_list */, 
-                     cl_event *         /* event */) CL_API_SUFFIX__VERSION_1_0;
+                     cl_event *         /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
                             
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueWriteBufferRect(cl_command_queue    /* command_queue */,
@@ -958,7 +958,7 @@
                          const void *        /* ptr */,
                          cl_uint             /* num_events_in_wait_list */,
                          const cl_event *    /* event_wait_list */,
-                         cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_1;
+                         cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
                             
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueFillBuffer(cl_command_queue   /* command_queue */,
@@ -969,7 +969,7 @@
                     size_t             /* size */, 
                     cl_uint            /* num_events_in_wait_list */, 
                     const cl_event *   /* event_wait_list */, 
-                    cl_event *         /* event */) CL_API_SUFFIX__VERSION_1_2;
+                    cl_event *         /* event */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
                             
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueCopyBuffer(cl_command_queue    /* command_queue */, 
@@ -980,7 +980,7 @@
                     size_t              /* size */, 
                     cl_uint             /* num_events_in_wait_list */,
                     const cl_event *    /* event_wait_list */,
-                    cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_0;
+                    cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
                             
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueCopyBufferRect(cl_command_queue    /* command_queue */, 
@@ -995,7 +995,7 @@
                         size_t              /* dst_slice_pitch */,
                         cl_uint             /* num_events_in_wait_list */,
                         const cl_event *    /* event_wait_list */,
-                        cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_1;
+                        cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
                             
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueReadImage(cl_command_queue     /* command_queue */,
@@ -1008,7 +1008,7 @@
                    void *               /* ptr */,
                    cl_uint              /* num_events_in_wait_list */,
                    const cl_event *     /* event_wait_list */,
-                   cl_event *           /* event */) CL_API_SUFFIX__VERSION_1_0;
+                   cl_event *           /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueWriteImage(cl_command_queue    /* command_queue */,
@@ -1021,7 +1021,7 @@
                     const void *        /* ptr */,
                     cl_uint             /* num_events_in_wait_list */,
                     const cl_event *    /* event_wait_list */,
-                    cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_0;
+                    cl_event *          /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueFillImage(cl_command_queue   /* command_queue */,
@@ -1031,7 +1031,7 @@
                    const size_t *     /* region[3] */, 
                    cl_uint            /* num_events_in_wait_list */, 
                    const cl_event *   /* event_wait_list */, 
-                   cl_event *         /* event */) CL_API_SUFFIX__VERSION_1_2;
+                   cl_event *         /* event */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
                             
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueCopyImage(cl_command_queue     /* command_queue */,
@@ -1042,7 +1042,7 @@
                    const size_t *       /* region[3] */, 
                    cl_uint              /* num_events_in_wait_list */,
                    const cl_event *     /* event_wait_list */,
-                   cl_event *           /* event */) CL_API_SUFFIX__VERSION_1_0;
+                   cl_event *           /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueCopyImageToBuffer(cl_command_queue /* command_queue */,
@@ -1053,7 +1053,7 @@
                            size_t           /* dst_offset */,
                            cl_uint          /* num_events_in_wait_list */,
                            const cl_event * /* event_wait_list */,
-                           cl_event *       /* event */) CL_API_SUFFIX__VERSION_1_0;
+                           cl_event *       /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueCopyBufferToImage(cl_command_queue /* command_queue */,
@@ -1064,7 +1064,7 @@
                            const size_t *   /* region[3] */, 
                            cl_uint          /* num_events_in_wait_list */,
                            const cl_event * /* event_wait_list */,
-                           cl_event *       /* event */) CL_API_SUFFIX__VERSION_1_0;
+                           cl_event *       /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY void * CL_API_CALL
 clEnqueueMapBuffer(cl_command_queue /* command_queue */,
@@ -1076,7 +1076,7 @@
                    cl_uint          /* num_events_in_wait_list */,
                    const cl_event * /* event_wait_list */,
                    cl_event *       /* event */,
-                   cl_int *         /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                   cl_int *         /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY void * CL_API_CALL
 clEnqueueMapImage(cl_command_queue  /* command_queue */,
@@ -1090,7 +1090,7 @@
                   cl_uint           /* num_events_in_wait_list */,
                   const cl_event *  /* event_wait_list */,
                   cl_event *        /* event */,
-                  cl_int *          /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                  cl_int *          /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueUnmapMemObject(cl_command_queue /* command_queue */,
@@ -1098,7 +1098,7 @@
                         void *           /* mapped_ptr */,
                         cl_uint          /* num_events_in_wait_list */,
                         const cl_event *  /* event_wait_list */,
-                        cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_0;
+                        cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueMigrateMemObjects(cl_command_queue       /* command_queue */,
@@ -1107,7 +1107,7 @@
                            cl_mem_migration_flags /* flags */,
                            cl_uint                /* num_events_in_wait_list */,
                            const cl_event *       /* event_wait_list */,
-                           cl_event *             /* event */) CL_API_SUFFIX__VERSION_1_2;
+                           cl_event *             /* event */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueNDRangeKernel(cl_command_queue /* command_queue */,
@@ -1118,14 +1118,14 @@
                        const size_t *   /* local_work_size */,
                        cl_uint          /* num_events_in_wait_list */,
                        const cl_event * /* event_wait_list */,
-                       cl_event *       /* event */) CL_API_SUFFIX__VERSION_1_0;
+                       cl_event *       /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueTask(cl_command_queue  /* command_queue */,
               cl_kernel         /* kernel */,
               cl_uint           /* num_events_in_wait_list */,
               const cl_event *  /* event_wait_list */,
-              cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_0;
+              cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueNativeKernel(cl_command_queue  /* command_queue */,
@@ -1137,19 +1137,19 @@
                       const void **     /* args_mem_loc */,
                       cl_uint           /* num_events_in_wait_list */,
                       const cl_event *  /* event_wait_list */,
-                      cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_0;
+                      cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueMarkerWithWaitList(cl_command_queue /* command_queue */,
                             cl_uint           /* num_events_in_wait_list */,
                             const cl_event *  /* event_wait_list */,
-                            cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_2;
+                            cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueBarrierWithWaitList(cl_command_queue /* command_queue */,
                              cl_uint           /* num_events_in_wait_list */,
                              const cl_event *  /* event_wait_list */,
-                             cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_2;
+                             cl_event *        /* event */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 
 
@@ -1162,7 +1162,7 @@
  */
 extern CL_API_ENTRY void * CL_API_CALL 
 clGetExtensionFunctionAddressForPlatform(cl_platform_id /* platform */,
-                                         const char *   /* func_name */) CL_API_SUFFIX__VERSION_1_2;
+                                         const char *   /* func_name */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
     
     
 // Deprecated OpenCL 1.1 APIs
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_ext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_ext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_ext.h	2018-02-25 22:24:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_ext.h	2018-05-15 13:14:05.000000000 -0700
@@ -82,19 +82,19 @@
 extern void clLogMessagesToSystemLogAPPLE(  const char * /* errstr */, 
                                             const void * /* private_info */, 
                                             size_t       /* cb */, 
-                                            void *       /* user_data */ )  CL_EXT_SUFFIX__VERSION_1_0;
+                                            void *       /* user_data */ )  CL_EXT_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 /* clLogMessagesToStdout sends all log messages to the file descriptor stdout   */
 extern void clLogMessagesToStdoutAPPLE(   const char * /* errstr */, 
                                           const void * /* private_info */, 
                                           size_t       /* cb */, 
-                                          void *       /* user_data */ )    CL_EXT_SUFFIX__VERSION_1_0;
+                                          void *       /* user_data */ )    CL_EXT_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 /* clLogMessagesToStderr sends all log messages to the file descriptor stderr   */
 extern void clLogMessagesToStderrAPPLE(   const char * /* errstr */, 
                                           const void * /* private_info */, 
                                           size_t       /* cb */, 
-                                          void *       /* user_data */ )    CL_EXT_SUFFIX__VERSION_1_0;
+                                          void *       /* user_data */ )    CL_EXT_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
     
 /* Extension: cl_APPLE_clut 
  * New APIs that allow apps to reduce the number of CL API calls they need to make
@@ -108,7 +108,7 @@
                                                   void *                        /* user_data */,
                                                   cl_command_queue_properties   /* queue_properties */,
                                                   cl_context *                  /* context */,
-                                                  cl_command_queue *            /* queues */)   CL_EXT_SUFFIX__VERSION_1_1;
+                                                  cl_command_queue *            /* queues */)   CL_EXT_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL clCreateProgramAndKernelsWithSourceAPPLE(
                                                        cl_context           /* context */,
@@ -121,21 +121,21 @@
                                                        cl_uint              /* num_kernels */,
                                                        const char **        /* kernel_name_strings */,
                                                        cl_program *         /* program */,
-                                                       cl_kernel *          /* kernels */)   CL_EXT_SUFFIX__VERSION_1_1;
+                                                       cl_kernel *          /* kernels */)   CL_EXT_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL clSetKernelArgsListAPPLE(cl_kernel /* kernel */, 
                                                                 cl_uint   /* num_args */, 
-                                                                ... )   CL_EXT_SUFFIX__VERSION_1_1;
+                                                                ... )   CL_EXT_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL clSetKernelArgsVaListAPPLE(cl_kernel /* kernel */, 
                                                                   cl_uint   /* num_args */, 
-                                                                  va_list   /* argp */)   CL_EXT_SUFFIX__VERSION_1_1;
+                                                                  va_list   /* argp */)   CL_EXT_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 #define CL_INVALID_ARG_NAME_APPLE   -1060
 extern CL_API_ENTRY cl_int CL_API_CALL clSetKernelArgByNameAPPLE(cl_kernel    /* kernel */,                                         
                                                                  const char * /* arg_name */,
                                                                  size_t       /* arg_size */,
-                                                                 const void * /* arg_value */) CL_EXT_SUFFIX__VERSION_1_1;
+                                                                 const void * /* arg_value */) CL_EXT_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 /* Extension: cl_APPLE_query_kernel_names
  * 
@@ -207,12 +207,12 @@
 typedef struct _cl_dag * cl_dag;
 typedef int              cl_dag_node;
   
-cl_dag clCreateDAGAPPLE(cl_context c) CL_EXT_SUFFIX__VERSION_1_2;
+cl_dag clCreateDAGAPPLE(cl_context c) CL_EXT_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 /* Extension: clReleaseDAGAPPLE
  * Release a DAG object used to create the final kernel
  */
-void clReleaseDAGAPPLE(cl_dag dag) CL_EXT_SUFFIX__VERSION_1_2;
+void clReleaseDAGAPPLE(cl_dag dag) CL_EXT_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 /* Extension: clGetDAGNodeAPPLE
  * For a given function 'f' created with clCreateDAGAPPLE(), set 0 or more
@@ -229,13 +229,13 @@
  * clEnqueueNDRangeKernel() on the output of clCreateKernelFromDAGAPPLE().
  */
 cl_dag_node clGetDAGNodeAPPLE(cl_dag d, cl_kernel f, cl_dag_node *args,
-                              unsigned *arg_indices, unsigned nargs) CL_EXT_SUFFIX__VERSION_1_2;
+                              unsigned *arg_indices, unsigned nargs) CL_EXT_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 /* Extension:  clCreateKernelFromDAGAPPLE
  * Given a DAG, ask CVMS to create a functional kernel from it.
  */
 cl_kernel clCreateKernelFromDAGAPPLE(cl_dag d, cl_uint n,
-                                     const cl_device_id *list) CL_EXT_SUFFIX__VERSION_1_2;
+                                     const cl_device_id *list) CL_EXT_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
   
 /* Extension: clCreateCommandQueueWithPropertiesAPPLE
  * Create a command queue for the specified device. The properties array
@@ -271,7 +271,7 @@
   clCreateCommandQueueWithPropertiesAPPLE (cl_context                          /* context */,
                                            cl_device_id                        /* device */,
                                            const cl_queue_properties_APPLE *   /* properties */,
-                                           cl_int *                            /* errcode_ret */) CL_EXT_SUFFIX__VERSION_1_2;
+                                           cl_int *                            /* errcode_ret */) CL_EXT_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 #define CL_QUEUE_PRIORITY_APPLE                           0x10000013
 #define CL_QUEUE_NUM_COMPUTE_UNITS_APPLE                  0x10000014
 #define CL_QUEUE_PRIORITY_BACKGROUND_APPLE                0x10000015
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_gl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_gl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_gl.h	2018-02-25 22:24:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_gl.h	2018-05-15 13:14:05.000000000 -0700
@@ -59,7 +59,7 @@
 clCreateFromGLBuffer(cl_context     /* context */,
                      cl_mem_flags   /* flags */,
                      cl_GLuint      /* bufobj */,
-                     int *          /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                     int *          /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_mem CL_API_CALL
 clCreateFromGLTexture(cl_context      /* context */,
@@ -67,25 +67,25 @@
                       cl_GLenum       /* target */,
                       cl_GLint        /* miplevel */,
                       cl_GLuint       /* texture */,
-                      cl_int *        /* errcode_ret */) CL_API_SUFFIX__VERSION_1_2;
+                      cl_int *        /* errcode_ret */) CL_API_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
     
 extern CL_API_ENTRY cl_mem CL_API_CALL
 clCreateFromGLRenderbuffer(cl_context   /* context */,
                            cl_mem_flags /* flags */,
                            cl_GLuint    /* renderbuffer */,
-                           cl_int *     /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0;
+                           cl_int *     /* errcode_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetGLObjectInfo(cl_mem                /* memobj */,
                   cl_gl_object_type *   /* gl_object_type */,
-                  cl_GLuint *           /* gl_object_name */) CL_API_SUFFIX__VERSION_1_0;
+                  cl_GLuint *           /* gl_object_name */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
                   
 extern CL_API_ENTRY cl_int CL_API_CALL
 clGetGLTextureInfo(cl_mem               /* memobj */,
                    cl_gl_texture_info   /* param_name */,
                    size_t               /* param_value_size */,
                    void *               /* param_value */,
-                   size_t *             /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0;
+                   size_t *             /* param_value_size_ret */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueAcquireGLObjects(cl_command_queue      /* command_queue */,
@@ -93,7 +93,7 @@
                           const cl_mem *        /* mem_objects */,
                           cl_uint               /* num_events_in_wait_list */,
                           const cl_event *      /* event_wait_list */,
-                          cl_event *            /* event */) CL_API_SUFFIX__VERSION_1_0;
+                          cl_event *            /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 extern CL_API_ENTRY cl_int CL_API_CALL
 clEnqueueReleaseGLObjects(cl_command_queue      /* command_queue */,
@@ -101,7 +101,7 @@
                           const cl_mem *        /* mem_objects */,
                           cl_uint               /* num_events_in_wait_list */,
                           const cl_event *      /* event_wait_list */,
-                          cl_event *            /* event */) CL_API_SUFFIX__VERSION_1_0;
+                          cl_event *            /* event */) CL_API_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);
 
 
 extern CL_API_ENTRY cl_mem CL_API_CALL
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_gl_ext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_gl_ext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_gl_ext.h	2018-02-25 22:24:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_gl_ext.h	2018-05-15 13:14:05.000000000 -0700
@@ -79,7 +79,7 @@
 								  cl_gl_platform_info /* param_name */,
 								  size_t /* param_value_size */,
 								  void *  __nullable /* param_value */,
-								  size_t * __nullable /* param_value_size_ret */)  CL_EXT_SUFFIX__VERSION_1_0;  
+								  size_t * __nullable /* param_value_size_ret */)  CL_EXT_SUFFIX__VERSION_1_0 CL_DEPRECATED(10.6, 10.14);  
 
 /* The list of supported param_name values and the information returned in param_value by 
  * clGetContextInfo are listed below:
@@ -106,7 +106,7 @@
 extern CL_API_ENTRY cl_event __nullable CL_API_CALL
 clCreateEventFromGLsyncKHR(cl_context __nonnull  /* context */,
                            cl_GLsync  __nonnull  /* cl_GLsync */,
-                           cl_int *   __nullable /* errcode_ret */) CL_EXT_SUFFIX__VERSION_1_1;
+                           cl_int *   __nullable /* errcode_ret */) CL_EXT_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 #ifdef AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER
 #if __has_feature(objc_class_property)
@@ -122,7 +122,7 @@
 										 size_t /* image_width */,
 										 size_t /* image_height */,
 										 IOSurfaceRef __nonnull/* iosurface */,
-										 cl_int * __nullable /* errcode_ret */) CL_EXT_SUFFIX__VERSION_1_1;
+										 cl_int * __nullable /* errcode_ret */) CL_EXT_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 typedef intptr_t cl_iosurface_properties_APPLE;
   
@@ -141,7 +141,7 @@
                       const cl_image_format * __nonnull         /* image_format */,
                       const cl_image_desc *   __nonnull         /* image_desc */,
                       cl_iosurface_properties_APPLE * __nonnull /* properties */,
-                      cl_int * __nullable                       /* errcode_ret */) CL_EXT_SUFFIX__VERSION_1_2;
+                      cl_int * __nullable                       /* errcode_ret */) CL_EXT_SUFFIX__VERSION_1_2 CL_DEPRECATED(10.8, 10.14);
 
 /* Query parameter name for clGetImageInfo that returns the IOSurface backing the image (IOSurfaceRef) */
 #define CL_IMAGE_IOSURFACE_APPLE                            0x1000001b /* Introduced in Mac OS X 10.9 */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_platform.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_platform.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_platform.h	2018-02-25 22:24:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/cl_platform.h	2018-05-15 13:14:05.000000000 -0700
@@ -25,12 +25,20 @@
 
 #ifndef __CL_PLATFORM_H
 #define __CL_PLATFORM_H
-
+#include <os/availability.h>
+#ifdef CL_SILENCE_DEPRECATION
+#define CL_DEPRECATED(__start__, __end__)
+#else
+#define CL_DEPRECATED(__start__ , __end__) API_DEPRECATED("(Define CL_SILENCE_DEPRECATION to hide this warning)", macos(__start__, __end__))
+#endif
 #ifdef __APPLE__
     /* Contains #defines for AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER below */
     #include <AvailabilityMacros.h>
+
 #endif
 
+
+
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -48,7 +56,7 @@
 #ifdef __APPLE__
     #define CL_EXTENSION_WEAK_LINK       __attribute__((weak_import))
     #define CL_API_SUFFIX__VERSION_1_0                  AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER
-    #define CL_EXT_SUFFIX__VERSION_1_0                  CL_EXTENSION_WEAK_LINK AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER
+    #define CL_EXT_SUFFIX__VERSION_1_0                  CL_EXTENSION_WEAK_LINK AVAILABLE_MAC_OS_X_VERSION_10_6_AND_LATER 
     #define CL_API_SUFFIX__VERSION_1_1                  AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER
     #define GCL_API_SUFFIX__VERSION_1_1                 AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER
     #define CL_EXT_SUFFIX__VERSION_1_1                  CL_EXTENSION_WEAK_LINK AVAILABLE_MAC_OS_X_VERSION_10_7_AND_LATER
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/gcl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/gcl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/OpenCL.framework/Headers/gcl.h	2018-02-25 22:24:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/OpenCL.framework/Headers/gcl.h	2018-05-15 13:14:05.000000000 -0700
@@ -83,7 +83,7 @@
 DISPATCH_RETURNS_RETAINED
 #endif
 extern dispatch_queue_t __nullable gcl_create_dispatch_queue(cl_queue_flags flags, 
-                                                  cl_device_id __nullable device_id) GCL_API_SUFFIX__VERSION_1_1;
+                                                  cl_device_id __nullable device_id) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // The following APIs describe how to create OpenCL memory objects
@@ -99,9 +99,9 @@
 //************************************************************************************************************************
 extern void * __nullable gcl_malloc(size_t bytes, 
                                     void * __nullable host_ptr, 
-                                    cl_malloc_flags flags) GCL_API_SUFFIX__VERSION_1_1;
+                                    cl_malloc_flags flags) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
-extern void gcl_free(void * __nonnull ptr) GCL_API_SUFFIX__VERSION_1_1;
+extern void gcl_free(void * __nonnull ptr) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //**********************************************************************************************************************************
 // gcl_create_image() creates a 2D image (depth = 1) or a 3D image (depth > 1).  
@@ -112,11 +112,11 @@
                                             size_t image_width, 
                                             size_t image_height, 
                                             size_t image_depth, 
-                                            IOSurfaceRef __nullable io_surface) GCL_API_SUFFIX__VERSION_1_1;
+                                            IOSurfaceRef __nullable io_surface) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
-extern void gcl_retain_image(cl_image __nonnull image) GCL_API_SUFFIX__VERSION_1_1;
+extern void gcl_retain_image(cl_image __nonnull image) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
-extern void gcl_release_image(cl_image __nonnull image) GCL_API_SUFFIX__VERSION_1_1;
+extern void gcl_release_image(cl_image __nonnull image) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // gcl_get_supported_image_formats() queries the image formats supported by the OpenCL device specified by device_id.
@@ -128,7 +128,7 @@
                                             cl_image_type image_type, 
                                             unsigned int num_entries, 
                                             cl_image_format * __nonnull image_formats, 
-                                            unsigned int * __nullable num_image_formats) GCL_API_SUFFIX__VERSION_1_1;
+                                            unsigned int * __nullable num_image_formats) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // The following APIs are OpenCL commands that can be passed in a block(s) to the GCD APIs that queue tasks for dispatch 
@@ -137,7 +137,7 @@
 //************************************************************************************************************************
 extern void gcl_memcpy(void * __nonnull dst, 
                        const void * __nonnull src, 
-                       size_t size) GCL_API_SUFFIX__VERSION_1_1;
+                       size_t size) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern void gcl_memcpy_rect(void * __nonnull dst, 
                             const void * __nonnull src, 
@@ -147,23 +147,23 @@
                             size_t dst_row_pitch, 
                             size_t dst_slice_pitch, 
                             size_t src_row_pitch, 
-                            size_t src_slice_pitch) GCL_API_SUFFIX__VERSION_1_1;
+                            size_t src_slice_pitch) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern void gcl_copy_image(cl_image __nonnull dst_image, 
                            cl_image __nonnull src_image, 
                            const size_t dst_origin[3], 
                            const size_t src_origin[3], 
-                           const size_t region[3]) GCL_API_SUFFIX__VERSION_1_1;
+                           const size_t region[3]) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern void gcl_copy_ptr_to_image(cl_mem __nonnull dst_image, 
                                   void * __nonnull src_ptr, 
                                   const size_t dst_origin[3], 
-                                  const size_t region[3]) GCL_API_SUFFIX__VERSION_1_1;
+                                  const size_t region[3]) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern void gcl_copy_image_to_ptr(void * __nonnull dst_ptr, 
                                   cl_image __nonnull src_image, 
                                   const size_t src_origin[3], 
-                                  const size_t region[3]) GCL_API_SUFFIX__VERSION_1_1;
+                                  const size_t region[3]) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // The following map functions allow you to map a region of the buffer or image into the host address space
@@ -171,32 +171,32 @@
 //************************************************************************************************************************
 extern void * __nullable gcl_map_ptr(void * __nonnull ptr, 
                                      cl_map_flags map_flags, 
-                                     size_t cb) GCL_API_SUFFIX__VERSION_1_1;
+                                     size_t cb) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
                          
 extern void * __nullable gcl_map_image(cl_image __nonnull image, 
                                        cl_map_flags map_flags, 
                                        const size_t origin[3], 
-                                       const size_t region[3]) GCL_API_SUFFIX__VERSION_1_1;
+                                       const size_t region[3]) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
                            
-extern void gcl_unmap(void * __nonnull) GCL_API_SUFFIX__VERSION_1_1;
+extern void gcl_unmap(void * __nonnull) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // gcl_create_kernel_from_block() is required to query the work-group size to use in cl_ndrange.local_work_size.  
 // This is needed to ensure good performance across GPUs as the work-group sizes vary across GPUs.
 //************************************************************************************************************************
-extern cl_kernel __nullable gcl_create_kernel_from_block(void * __nonnull kernel_block_ptr) GCL_API_SUFFIX__VERSION_1_1;
+extern cl_kernel __nullable gcl_create_kernel_from_block(void * __nonnull kernel_block_ptr) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern void gcl_get_kernel_block_workgroup_info(void * __nonnull kernel_block_ptr, 
                                                 cl_kernel_work_group_info param_name, 
                                                 size_t param_value_size, 
                                                 void * __nonnull param_value, 
-                                                size_t *__nullable param_value_size_ret) GCL_API_SUFFIX__VERSION_1_1;
+                                                size_t *__nullable param_value_size_ret) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // gcl_get_device_id_with_dispatch_queue() returns the cl_device_id.  This can then be used to query device information 
 // using the clGetDeviceInfo OpenCL API.
 //************************************************************************************************************************
-extern cl_device_id __nullable gcl_get_device_id_with_dispatch_queue(dispatch_queue_t __nonnull queue) GCL_API_SUFFIX__VERSION_1_1;
+extern cl_device_id __nullable gcl_get_device_id_with_dispatch_queue(dispatch_queue_t __nonnull queue) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // gcl_set_finalizer() sets the finalizer function for any objects created by gcl_malloc or gcl_create_***  
@@ -204,22 +204,22 @@
 //************************************************************************************************************************
 extern void gcl_set_finalizer(void * __nonnull object, 
                               void (* __nonnull cl_pfn_finalizer)(void * __nonnull object, void * __nullable user_data), 
-                              void * __nullable user_data) GCL_API_SUFFIX__VERSION_1_1;
+                              void * __nullable user_data) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // The following APIs allows you to measure the time it takes to execute a set of CL commands in a block
 // gcl_start_timer starts the timer.  gcl_stop_timer will return the time elapsed in seconds.
 //************************************************************************************************************************
-extern cl_timer gcl_start_timer(void) GCL_API_SUFFIX__VERSION_1_1;
+extern cl_timer gcl_start_timer(void) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
-extern double gcl_stop_timer(cl_timer t) GCL_API_SUFFIX__VERSION_1_1;
+extern double gcl_stop_timer(cl_timer t) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // Create a buffer cl_mem object from ptr returned by gcl_malloc. This cl_mem object can be used by CL API calls and enables
 // sharing of objects between GCL and the OpenCL API. The cl_mem object references the data store associated with 
 // ptr. The cl_mem objects created using gcl_create_buffer_from_ptr must be released before ptr is freed using gcl_free. 
 //************************************************************************************************************************
-extern cl_mem __nullable gcl_create_buffer_from_ptr(void * __nonnull ptr) GCL_API_SUFFIX__VERSION_1_1;
+extern cl_mem __nullable gcl_create_buffer_from_ptr(void * __nonnull ptr) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // The following APIs implement sharing of OpenGL vertex buffer, texture and renderbuffer objects with OpenCL.
@@ -227,13 +227,13 @@
 // A cl_image is equivalent to the cl_mem object returned by clCreateFromGLTexture{2D|3D} or clCreateFromGLRenderbuffer 
 // and can be used by both GCL and OpenCL APIs.
 //************************************************************************************************************************
-extern void * __nullable gcl_gl_create_ptr_from_buffer(GLuint bufobj) GCL_API_SUFFIX__VERSION_1_1;
+extern void * __nullable gcl_gl_create_ptr_from_buffer(GLuint bufobj) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 extern cl_image __nullable gcl_gl_create_image_from_texture(GLenum texture_target, 
                                                             GLint mip_level, 
-                                                            GLuint texture) GCL_API_SUFFIX__VERSION_1_1;
+                                                            GLuint texture) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
-extern cl_image __nullable gcl_gl_create_image_from_renderbuffer(GLuint render_buffer) GCL_API_SUFFIX__VERSION_1_1;
+extern cl_image __nullable gcl_gl_create_image_from_renderbuffer(GLuint render_buffer) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
  
 //************************************************************************************************************************
 // The following APIs passed in a block(s) to a dispatch queue implement synchronization of commands between OpenGL and OpenCL.
@@ -246,7 +246,7 @@
 //
 // The sharegroup can only be specified once.
 //************************************************************************************************************************
-extern void gcl_gl_set_sharegroup(void* __nonnull share) GCL_API_SUFFIX__VERSION_1_1;
+extern void gcl_gl_set_sharegroup(void* __nonnull share) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
 
 //************************************************************************************************************************
 // The following APIs allow the OpenCL objects underlying the GCL implementation to be obtained for interoperation 
@@ -256,7 +256,7 @@
 //************************************************************************************************************************
 // gcl_get_context() returns the cl_context used by all GCL dispatch queues. The context may not be retained or released.
 //************************************************************************************************************************
-extern cl_context __nullable gcl_get_context(void) GCL_API_SUFFIX__VERSION_1_1;
+extern cl_context __nullable gcl_get_context(void) GCL_API_SUFFIX__VERSION_1_1 CL_DEPRECATED(10.7, 10.14);
   
 #ifdef __cplusplus
 }

```
