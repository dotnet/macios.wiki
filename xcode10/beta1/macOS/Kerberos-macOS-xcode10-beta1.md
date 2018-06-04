#Kerberos.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/CredentialsCache2.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/CredentialsCache2.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/CredentialsCache2.h	2017-10-06 20:03:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/CredentialsCache2.h	2018-05-15 12:17:55.000000000 -0700
@@ -311,12 +311,6 @@
                  infoNC ***io_info)
 CCAPI_DEPRECATED;
 
-CCACHE_API cc_int32 
-cc_lock_request (apiCB          *in_context,
-                 const ccache_p *in_ccache,
-                 const cc_int32  in_lock_type)
-CCAPI_DEPRECATED;
-
 #if TARGET_OS_MAC
 #pragma pack(pop)
 #endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/com_err.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/com_err.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/com_err.h	2017-10-06 20:03:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/com_err.h	2018-05-15 12:17:55.000000000 -0700
@@ -95,7 +95,6 @@
 void com_err_va (const char *progname, errcode_t code, const char *format, va_list args);
 
 const char *error_message (errcode_t code);
-const char *error_manager (errcode_t code);
 
 com_err_handler_t set_com_err_hook(com_err_handler_t handler);
 com_err_handler_t reset_com_err_hook(void);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi.h	2017-10-06 20:03:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi.h	2018-05-15 12:17:55.000000000 -0700
@@ -638,22 +638,6 @@
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
-gss_import_name_object(
-    OM_uint32 *,        /* minor_status */
-    void *,             /* input_name */
-    gss_OID,            /* input_name_type */
-    gss_name_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* output_name */
-
-/* New for V2 */
-OM_uint32 KRB5_CALLCONV
-gss_export_name_object(
-    OM_uint32 *,        /* minor_status */
-    gss_name_t,         /* input_name */
-    gss_OID,            /* desired_name_type */
-    void **) GSSKRB_APPLE_DEPRECATED("use GSS.framework");           /* output_name */
-
-/* New for V2 */
-OM_uint32 KRB5_CALLCONV
 gss_add_cred(
     OM_uint32 *,        /* minor_status */
     gss_cred_id_t,      /* input_cred_handle */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi_krb5.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi_krb5.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi_krb5.h	2017-10-06 20:03:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi_krb5.h	2018-05-15 12:17:55.000000000 -0700
@@ -76,7 +76,6 @@
 
 GSS_DLLIMP extern const gss_OID_desc * const gss_mech_krb5;
 GSS_DLLIMP extern const gss_OID_desc * const gss_mech_krb5_old;
-GSS_DLLIMP extern const gss_OID_desc * const gss_mech_krb5_wrong;
 GSS_DLLIMP extern const gss_OID_set_desc * const gss_mech_set_krb5;
 GSS_DLLIMP extern const gss_OID_set_desc * const gss_mech_set_krb5_old;
 GSS_DLLIMP extern const gss_OID_set_desc * const gss_mech_set_krb5_both;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/krb5.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/krb5.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/krb5.h	2017-10-06 20:03:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/krb5.h	2018-05-15 12:17:55.000000000 -0700
@@ -494,11 +494,6 @@
 		    size_t *blocksize) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
 
 krb5_error_code KRB5_CALLCONV
-    krb5_c_keylengths
-    (krb5_context context, krb5_enctype enctype,
-		    size_t *keybytes, size_t *keylength) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
-
-krb5_error_code KRB5_CALLCONV
 	krb5_c_init_state
 (krb5_context context,
 const krb5_keyblock *key, krb5_keyusage usage,
@@ -509,22 +504,10 @@
 (krb5_context context, const krb5_keyblock *key, krb5_data *state) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
 
 krb5_error_code KRB5_CALLCONV
-    krb5_c_prf (krb5_context, const krb5_keyblock *,
-		krb5_data *in, krb5_data *out) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
-
-krb5_error_code KRB5_CALLCONV
-    krb5_c_prf_length (krb5_context, krb5_enctype, size_t *outlen) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
-
-krb5_error_code KRB5_CALLCONV
     krb5_c_make_random_key
     (krb5_context context, krb5_enctype enctype,
 		    krb5_keyblock *k5_random_key) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
 
-krb5_error_code KRB5_CALLCONV
-    krb5_c_random_to_key
-    (krb5_context context, krb5_enctype enctype,
-		    krb5_data *random_data, krb5_keyblock *k5_random_key) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
-
 /* Register a new entropy sample  with the PRNG. may cause
 * the PRNG to be reseeded, although this is not guaranteed.  See previous randsource definitions
 * for information on how each source should be used.
@@ -1328,9 +1311,6 @@
 krb5_error_code KRB5_CALLCONV
 krb5_cc_set_flags (krb5_context context, krb5_ccache cache, krb5_flags flags) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
 
-krb5_error_code KRB5_CALLCONV
-krb5_cc_get_flags (krb5_context context, krb5_ccache cache, krb5_flags *flags) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
-
 const char * KRB5_CALLCONV
 krb5_cc_get_type (krb5_context context, krb5_ccache cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
 
@@ -2119,10 +2099,6 @@
 	(krb5_context,
 		const char *,
 		char *** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
-krb5_error_code KRB5_CALLCONV krb5_get_fallback_host_realm
-	(krb5_context,
-		krb5_data *,
-		char *** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
 krb5_error_code KRB5_CALLCONV krb5_free_host_realm
 	(krb5_context,
 		char * const * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
@@ -2722,8 +2698,6 @@
 #define KRB5_PLUGIN_OP_NOTSUPP                   (-1765328134L)
 #define ERROR_TABLE_BASE_krb5 (-1765328384L)
 
-extern const struct error_table et_krb5_error_table;
-
 #if !defined(_WIN32)
 /* for compatibility with older versions... */
 extern void initialize_krb5_error_table (void) /*@modifies internalState@*/;
@@ -2784,15 +2758,6 @@
 #define KRB5_LOG_ERROR                           (-1780008409L)
 #define ERROR_TABLE_BASE_kdb5 (-1780008448L)
 
-extern const struct error_table et_kdb5_error_table;
-
-#if !defined(_WIN32)
-/* for compatibility with older versions... */
-extern void initialize_kdb5_error_table (void) /*@modifies internalState@*/;
-#else
-#define initialize_kdb5_error_table()
-#endif
-
 #if !defined(_WIN32)
 #define init_kdb5_err_tbl initialize_kdb5_error_table
 #define kdb5_err_base ERROR_TABLE_BASE_kdb5
@@ -2863,15 +2828,6 @@
 #define KV5M_GSS_QUEUE                           (-1760647368L)
 #define ERROR_TABLE_BASE_kv5m (-1760647424L)
 
-extern const struct error_table et_kv5m_error_table;
-
-#if !defined(_WIN32)
-/* for compatibility with older versions... */
-extern void initialize_kv5m_error_table (void) /*@modifies internalState@*/;
-#else
-#define initialize_kv5m_error_table()
-#endif
-
 #if !defined(_WIN32)
 #define init_kv5m_err_tbl initialize_kv5m_error_table
 #define kv5m_err_base ERROR_TABLE_BASE_kv5m
@@ -2894,8 +2850,6 @@
 #define KRB524_KRB4_DISABLED                     (-1750206200L)
 #define ERROR_TABLE_BASE_k524 (-1750206208L)
 
-extern const struct error_table et_k524_error_table;
-
 #if !defined(_WIN32)
 /* for compatibility with older versions... */
 extern void initialize_k524_error_table (void) /*@modifies internalState@*/;
@@ -2929,8 +2883,6 @@
 #define ASN1_MISSING_EOC                         (1859794444L)
 #define ERROR_TABLE_BASE_asn1 (1859794432L)
 
-extern const struct error_table et_asn1_error_table;
-
 #if !defined(_WIN32)
 /* for compatibility with older versions... */
 extern void initialize_asn1_error_table (void) /*@modifies internalState@*/;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/preauth_plugin.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/preauth_plugin.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/preauth_plugin.h	2017-10-06 20:03:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/preauth_plugin.h	2018-05-15 12:17:55.000000000 -0700
@@ -478,30 +478,4 @@
 
 } krb5plugin_preauth_server_ftable_v1;
 
-
-/*
- * This function allows a preauth plugin to obtain preauth
- * options.  The preauth_data returned from this function
- * should be freed by calling krb5_get_init_creds_opt_free_pa().
- *
- * The 'opt' pointer supplied to this function must have been
- * obtained using krb5_get_init_creds_opt_alloc()
- */
-krb5_error_code KRB5_CALLCONV
-krb5_get_init_creds_opt_get_pa
-		(krb5_context context,
-		krb5_get_init_creds_opt *opt,
-		int *num_preauth_data,
-		krb5_gic_opt_pa_data **preauth_data);
-
-/*
- * This function frees the preauth_data that was returned by
- * krb5_get_init_creds_opt_get_pa().
- */
-void KRB5_CALLCONV
-krb5_get_init_creds_opt_free_pa
-		(krb5_context context,
-		 int num_preauth_data,
-		 krb5_gic_opt_pa_data *preauth_data);
-
 #endif /* KRB5_PREAUTH_PLUGIN_H_INCLUDED */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/profile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/profile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kerberos.framework/Headers/profile.h	2017-10-06 20:03:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Kerberos.framework/Headers/profile.h	2018-05-15 12:17:55.000000000 -0700
@@ -188,8 +188,6 @@
 #define PROF_MAGIC_FILE_DATA                     (-1429577698L)
 #define ERROR_TABLE_BASE_prof (-1429577728L)
 
-extern const struct error_table et_prof_error_table;
-
 #if !defined(_WIN32)
 /* for compatibility with older versions... */
 extern void initialize_prof_error_table (void) /*@modifies internalState@*/;

```