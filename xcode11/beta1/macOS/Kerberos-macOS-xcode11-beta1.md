#Kerberos.framework

``` diff
diff -ruN /tmp/70810-24984/Kerberos.framework/Headers/gssapi.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi.h
--- /tmp/70810-24984/Kerberos.framework/Headers/gssapi.h	2019-06-05 16:45:50.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi.h	2019-06-01 13:49:34.000000000 -0700
@@ -8,6 +8,7 @@
 /* This is the gssapi.h prologue. */
 #include <stdint.h>
 #include <inttypes.h>
+#include <Availability.h>
 /* no xom.h */
 /* End of gssapi.h prologue. */
 /* -*- mode: c; indent-tabs-mode: nil -*- */
@@ -450,12 +451,12 @@
     gss_cred_usage_t,   /* cred_usage */
     gss_cred_id_t *,    /* output_cred_handle */
     gss_OID_set *,      /* actual_mechs */
-    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");       /* time_rec */
+    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);       /* time_rec */
 
 OM_uint32 KRB5_CALLCONV
 gss_release_cred(
     OM_uint32 *,        /* minor_status */
-    gss_cred_id_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");   /* cred_handle */
+    gss_cred_id_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);   /* cred_handle */
 
 OM_uint32 KRB5_CALLCONV
 gss_init_sec_context(
@@ -471,7 +472,7 @@
     gss_OID *,          /* actual_mech_type */
     gss_buffer_t,       /* output_token */
     OM_uint32 *,        /* ret_flags */
-    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");       /* time_rec */
+    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);       /* time_rec */
 
 OM_uint32 KRB5_CALLCONV
 gss_accept_sec_context(
@@ -485,27 +486,27 @@
     gss_buffer_t,               /* output_token */
     OM_uint32 *,                /* ret_flags */
     OM_uint32 *,                /* time_rec */
-    gss_cred_id_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");           /* delegated_cred_handle */
+    gss_cred_id_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);           /* delegated_cred_handle */
 
 OM_uint32 KRB5_CALLCONV
 gss_process_context_token(
     OM_uint32 *,        /* minor_status */
     gss_ctx_id_t,       /* context_handle */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* token_buffer */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* token_buffer */
 
 
 OM_uint32 KRB5_CALLCONV
 gss_delete_sec_context(
     OM_uint32 *,        /* minor_status */
     gss_ctx_id_t *,     /* context_handle */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* output_token */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* output_token */
 
 
 OM_uint32 KRB5_CALLCONV
 gss_context_time(
     OM_uint32 *,        /* minor_status */
     gss_ctx_id_t,       /* context_handle */
-    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");       /* time_rec */
+    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);       /* time_rec */
 
 
 /* New for V2 */
@@ -515,7 +516,7 @@
     gss_ctx_id_t,       /* context_handle */
     gss_qop_t,          /* qop_req */
     gss_buffer_t,       /* message_buffer */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* message_token */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* message_token */
 
 
 /* New for V2 */
@@ -525,7 +526,7 @@
                gss_buffer_t,    /* message_buffer */
                gss_buffer_t,    /* message_token */
                gss_qop_t *      /* qop_state */
-) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
@@ -536,7 +537,7 @@
     gss_qop_t,          /* qop_req */
     gss_buffer_t,       /* input_message_buffer */
     int *,              /* conf_state */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* output_message_buffer */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* output_message_buffer */
 
 
 /* New for V2 */
@@ -547,7 +548,7 @@
     gss_buffer_t,       /* input_message_buffer */
     gss_buffer_t,       /* output_message_buffer */
     int *,              /* conf_state */
-    gss_qop_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");       /* qop_state */
+    gss_qop_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);       /* qop_state */
 
 
 OM_uint32 KRB5_CALLCONV
@@ -557,13 +558,13 @@
     int,                /* status_type */
     gss_OID,            /* mech_type (used to be const) */
     OM_uint32 *,        /* message_context */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* status_string */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* status_string */
 
 
 OM_uint32 KRB5_CALLCONV
 gss_indicate_mechs(
     OM_uint32 *,        /* minor_status */
-    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");     /* mech_set */
+    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);     /* mech_set */
 
 
 OM_uint32 KRB5_CALLCONV
@@ -571,7 +572,7 @@
     OM_uint32 *,        /* minor_status */
     gss_name_t,         /* name1 */
     gss_name_t,         /* name2 */
-    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");             /* name_equal */
+    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);             /* name_equal */
 
 
 OM_uint32 KRB5_CALLCONV
@@ -579,7 +580,7 @@
     OM_uint32 *,        /* minor_status */
     gss_name_t,         /* input_name */
     gss_buffer_t,       /* output_name_buffer */
-    gss_OID *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");         /* output_name_type */
+    gss_OID *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);         /* output_name_type */
 
 
 OM_uint32 KRB5_CALLCONV
@@ -587,22 +588,22 @@
     OM_uint32 *,        /* minor_status */
     gss_buffer_t,       /* input_name_buffer */
     gss_OID,            /* input_name_type(used to be const) */
-    gss_name_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* output_name */
+    gss_name_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* output_name */
 
 OM_uint32 KRB5_CALLCONV
 gss_release_name(
     OM_uint32 *,        /* minor_status */
-    gss_name_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* input_name */
+    gss_name_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* input_name */
 
 OM_uint32 KRB5_CALLCONV
 gss_release_buffer(
     OM_uint32 *,        /* minor_status */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* buffer */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* buffer */
 
 OM_uint32 KRB5_CALLCONV
 gss_release_oid_set(
     OM_uint32 *,        /* minor_status */
-    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");     /* set */
+    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);     /* set */
 
 OM_uint32 KRB5_CALLCONV
 gss_inquire_cred(
@@ -611,7 +612,7 @@
     gss_name_t *,       /* name */
     OM_uint32 *,        /* lifetime */
     gss_cred_usage_t *, /* cred_usage */
-    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");     /* mechanisms */
+    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);     /* mechanisms */
 
 /* Last argument new for V2 */
 OM_uint32 KRB5_CALLCONV
@@ -624,7 +625,7 @@
     gss_OID *,          /* mech_type */
     OM_uint32 *,        /* ctx_flags */
     int *,              /* locally_initiated */
-    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");             /* open */
+    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);             /* open */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
@@ -634,7 +635,7 @@
     int,                /* conf_req_flag */
     gss_qop_t,          /* qop_req */
     OM_uint32,          /* req_output_size */
-    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");       /* max_input_size */
+    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);       /* max_input_size */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
@@ -649,7 +650,7 @@
     gss_cred_id_t *,    /* output_cred_handle */
     gss_OID_set *,      /* actual_mechs */
     OM_uint32 *,        /* initiator_time_rec */
-    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");       /* acceptor_time_rec */
+    OM_uint32 *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);       /* acceptor_time_rec */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
@@ -660,40 +661,40 @@
     gss_name_t *,               /* name */
     OM_uint32 *,                /* initiator_lifetime */
     OM_uint32 *,                /* acceptor_lifetime */
-    gss_cred_usage_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");        /* cred_usage */
+    gss_cred_usage_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);        /* cred_usage */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_export_sec_context(
     OM_uint32 *,        /* minor_status */
     gss_ctx_id_t *,     /* context_handle */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* interprocess_token */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* interprocess_token */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_import_sec_context(
     OM_uint32 *,        /* minor_status */
     gss_buffer_t,       /* interprocess_token */
-    gss_ctx_id_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");    /* context_handle */
+    gss_ctx_id_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);    /* context_handle */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_release_oid(
     OM_uint32 *,        /* minor_status */
-    gss_OID *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");         /* oid */
+    gss_OID *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);         /* oid */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_create_empty_oid_set(
     OM_uint32 *,        /* minor_status */
-    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");     /* oid_set */
+    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);     /* oid_set */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_add_oid_set_member(
     OM_uint32 *,        /* minor_status */
     gss_OID,            /* member_oid */
-    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");     /* oid_set */
+    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);     /* oid_set */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
@@ -701,35 +702,35 @@
     OM_uint32 *,        /* minor_status */
     gss_OID,            /* member */
     gss_OID_set,        /* set */
-    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");             /* present */
+    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);             /* present */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_str_to_oid(
     OM_uint32 *,        /* minor_status */
     gss_buffer_t,       /* oid_str */
-    gss_OID *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");         /* oid */
+    gss_OID *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);         /* oid */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_oid_to_str(
     OM_uint32 *,        /* minor_status */
     gss_OID,            /* oid */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* oid_str */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* oid_str */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_inquire_names_for_mech(
     OM_uint32 *,        /* minor_status */
     gss_OID,            /* mechanism */
-    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");     /* name_types */
+    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);     /* name_types */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_inquire_mechs_for_name(
     OM_uint32 *,        /* minor_status */
     const gss_name_t,   /* input_name */
-    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");     /* mech_types */
+    gss_OID_set *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);     /* mech_types */
 
 /*
  * The following routines are obsolete variants of gss_get_mic, gss_wrap,
@@ -744,7 +745,7 @@
     gss_ctx_id_t,       /* context_handle */
     int,                /* qop_req */
     gss_buffer_t,       /* message_buffer */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* message_token */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* message_token */
 
 OM_uint32 KRB5_CALLCONV
 gss_verify(
@@ -752,7 +753,7 @@
     gss_ctx_id_t,       /* context_handle */
     gss_buffer_t,       /* message_buffer */
     gss_buffer_t,       /* token_buffer */
-    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");             /* qop_state */
+    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);             /* qop_state */
 
 OM_uint32 KRB5_CALLCONV
 gss_seal(
@@ -762,7 +763,7 @@
     int,                /* qop_req */
     gss_buffer_t,       /* input_message_buffer */
     int *,              /* conf_state */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* output_message_buffer */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* output_message_buffer */
 
 OM_uint32 KRB5_CALLCONV
 gss_unseal(
@@ -771,21 +772,21 @@
     gss_buffer_t,       /* input_message_buffer */
     gss_buffer_t,       /* output_message_buffer */
     int *,              /* conf_state */
-    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");             /* qop_state */
+    int *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);             /* qop_state */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_export_name(
     OM_uint32  *,       /* minor_status */
     const gss_name_t,   /* input_name */
-    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* exported_name */
+    gss_buffer_t) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* exported_name */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
 gss_duplicate_name(
     OM_uint32  *,       /* minor_status */
     const gss_name_t,   /* input_name */
-    gss_name_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* dest_name */
+    gss_name_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* dest_name */
 
 /* New for V2 */
 OM_uint32 KRB5_CALLCONV
@@ -793,7 +794,7 @@
     OM_uint32  *,       /* minor_status */
     const gss_name_t,   /* input_name */
     const gss_OID,      /* mech_type */
-    gss_name_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");      /* output_name */
+    gss_name_t *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);      /* output_name */
 
 #if TARGET_OS_MAC
 #    pragma pack(pop)
diff -ruN /tmp/70810-24984/Kerberos.framework/Headers/gssapi_krb5.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi_krb5.h
--- /tmp/70810-24984/Kerberos.framework/Headers/gssapi_krb5.h	2019-06-05 16:45:50.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/gssapi_krb5.h	2019-06-01 13:49:34.000000000 -0700
@@ -1,5 +1,6 @@
 /* This is the gssapi_krb5.h prologue. */
 #include <stdint.h>
+#include <Availability.h>
 /* End of gssapi_krb5.h prologue. */
 /* -*- mode: c; indent-tabs-mode: nil -*- */
 /*
@@ -165,21 +166,21 @@
 /* Alias for Heimdal compat. */
 #define gsskrb5_register_acceptor_identity krb5_gss_register_acceptor_identity
 
-OM_uint32 KRB5_CALLCONV krb5_gss_register_acceptor_identity(const char *) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+OM_uint32 KRB5_CALLCONV krb5_gss_register_acceptor_identity(const char *) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 OM_uint32 KRB5_CALLCONV gss_krb5_get_tkt_flags(
     OM_uint32 *minor_status,
     gss_ctx_id_t context_handle,
-    krb5_flags *ticket_flags) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+    krb5_flags *ticket_flags) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 OM_uint32 KRB5_CALLCONV gss_krb5_copy_ccache(
     OM_uint32 *minor_status,
     gss_cred_id_t cred_handle,
-    krb5_ccache out_ccache) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+    krb5_ccache out_ccache) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 OM_uint32 KRB5_CALLCONV gss_krb5_ccache_name(
     OM_uint32 *minor_status, const char *name,
-    const char **out_name) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+    const char **out_name) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*
  * gss_krb5_set_allowable_enctypes
@@ -195,7 +196,7 @@
  * the default credential.
  *
  * The purpose of this function is to limit the keys that may
- * be exported via gss_krb5_export_lucid_sec_context() GSSKRB_APPLE_DEPRECATED("use GSS.framework"); thus it
+ * be exported via gss_krb5_export_lucid_sec_context(); thus it
  * should limit the enctypes of all keys that will be needed
  * after the security context has been established.
  * (i.e. context establishment may use a session key with a
@@ -208,7 +209,7 @@
 gss_krb5_set_allowable_enctypes(OM_uint32 *minor_status,
                                 gss_cred_id_t cred,
                                 OM_uint32 num_ktypes,
-                                krb5_enctype *ktypes) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+                                krb5_enctype *ktypes) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*
  * Returns a non-opaque (lucid) version of the internal context
@@ -243,7 +244,7 @@
  *      gss_ctx_id_t *ctx_handle;
  *
  *      maj_stat = gss_krb5_export_lucid_sec_context(&min_stat,
- *                      ctx_handle, 1, &return_ctx) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+ *                      ctx_handle, 1, &return_ctx);
  *      // Verify success
  *
  *      vers = ((gss_krb5_lucid_context_version_t *)return_ctx)->version;
@@ -262,7 +263,7 @@
 gss_krb5_export_lucid_sec_context(OM_uint32 *minor_status,
                                   gss_ctx_id_t *context_handle,
                                   OM_uint32 version,
-                                  void **kctx) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+                                  void **kctx) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 
 
@@ -298,7 +299,7 @@
 apple_gss_krb5_export_authdata_if_relevant_context(OM_uint32 *minor_status,
                   gss_ctx_id_t *context_handle,
                   OM_uint32 version,
-                  void **kctx) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+                  void **kctx) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*
 * Frees the allocated storage associated with an
@@ -306,7 +307,7 @@
 */
 OM_uint32 KRB5_CALLCONV
 apple_gss_krb5_free_authdata_if_relevant(OM_uint32 *minor_status,
-void *kctx) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+void *kctx) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 
 
@@ -316,14 +317,14 @@
  */
 OM_uint32 KRB5_CALLCONV
 gss_krb5_free_lucid_sec_context(OM_uint32 *minor_status,
-                                void *kctx) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+                                void *kctx) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #define GSS_KRB5_UI_ALLOW	1
 #define GSS_KRB5_UI_DENY	2
 #define GSS_KRB5_UI_PROBE	3
 
 OM_uint32 KRB5_CALLCONV
-gss_krb5_ui(OM_uint32 * /* minor_status */, OM_uint32 /* flag */) GSSKRB_APPLE_DEPRECATED("use GSS.framework");
+gss_krb5_ui(OM_uint32 * /* minor_status */, OM_uint32 /* flag */) GSSKRB_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #ifdef __cplusplus
 }
diff -ruN /tmp/70810-24984/Kerberos.framework/Headers/krb5.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/krb5.h
--- /tmp/70810-24984/Kerberos.framework/Headers/krb5.h	2019-06-05 16:45:50.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/krb5.h	2019-06-01 13:49:34.000000000 -0700
@@ -315,7 +315,7 @@
 /*
  * Referral-specific functions.
  */
-krb5_boolean KRB5_CALLCONV krb5_is_referral_realm(const krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_boolean KRB5_CALLCONV krb5_is_referral_realm(const krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*
  * end "base-defs.h"
@@ -475,38 +475,38 @@
     krb5_c_encrypt
     (krb5_context context, const krb5_keyblock *key,
 		    krb5_keyusage usage, const krb5_data *cipher_state,
-		    const krb5_data *input, krb5_enc_data *output) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    const krb5_data *input, krb5_enc_data *output) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
     krb5_c_decrypt
     (krb5_context context, const krb5_keyblock *key,
 		    krb5_keyusage usage, const krb5_data *cipher_state,
-		    const krb5_enc_data *input, krb5_data *output) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    const krb5_enc_data *input, krb5_data *output) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
     krb5_c_encrypt_length
     (krb5_context context, krb5_enctype enctype,
-		    size_t inputlen, size_t *length) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    size_t inputlen, size_t *length) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
     krb5_c_block_size
     (krb5_context context, krb5_enctype enctype,
-		    size_t *blocksize) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    size_t *blocksize) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 	krb5_c_init_state
 (krb5_context context,
 const krb5_keyblock *key, krb5_keyusage usage,
-krb5_data *new_state) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_data *new_state) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 	krb5_c_free_state
-(krb5_context context, const krb5_keyblock *key, krb5_data *state) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+(krb5_context context, const krb5_keyblock *key, krb5_data *state) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
     krb5_c_make_random_key
     (krb5_context context, krb5_enctype enctype,
-		    krb5_keyblock *k5_random_key) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    krb5_keyblock *k5_random_key) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /* Register a new entropy sample  with the PRNG. may cause
 * the PRNG to be reseeded, although this is not guaranteed.  See previous randsource definitions
@@ -514,12 +514,12 @@
 */
 krb5_error_code KRB5_CALLCONV
 	krb5_c_random_add_entropy
-(krb5_context context, unsigned int  randsource_id, const krb5_data *data) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+(krb5_context context, unsigned int  randsource_id, const krb5_data *data) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 
 krb5_error_code KRB5_CALLCONV
     krb5_c_random_make_octets
-    (krb5_context context, krb5_data *data) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+    (krb5_context context, krb5_data *data) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*
 * Collect entropy from the OS if possible. strong requests that as strong 
@@ -532,35 +532,35 @@
 */
 krb5_error_code KRB5_CALLCONV
 krb5_c_random_os_entropy
-(krb5_context context, int strong, int *success) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+(krb5_context context, int strong, int *success) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*deprecated*/ krb5_error_code KRB5_CALLCONV
     krb5_c_random_seed
-    (krb5_context context, krb5_data *data) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+    (krb5_context context, krb5_data *data) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
     krb5_c_string_to_key
     (krb5_context context, krb5_enctype enctype,
 		    const krb5_data *string, const krb5_data *salt,
-		    krb5_keyblock *key) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    krb5_keyblock *key) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
 krb5_c_string_to_key_with_params(krb5_context context,
 				 krb5_enctype enctype,
 				 const krb5_data *string,
 				 const krb5_data *salt,
 				 const krb5_data *params,
-				 krb5_keyblock *key) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+				 krb5_keyblock *key) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
     krb5_c_enctype_compare
     (krb5_context context, krb5_enctype e1, krb5_enctype e2,
-		    krb5_boolean *similar) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    krb5_boolean *similar) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
     krb5_c_make_checksum
     (krb5_context context, krb5_cksumtype cksumtype,
 		    const krb5_keyblock *key, krb5_keyusage usage,
-		    const krb5_data *input, krb5_checksum *cksum) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    const krb5_data *input, krb5_checksum *cksum) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
     
 krb5_error_code KRB5_CALLCONV
     krb5_c_verify_checksum
@@ -568,17 +568,17 @@
 		    const krb5_keyblock *key, krb5_keyusage usage,
 		    const krb5_data *data,
 		    const krb5_checksum *cksum,
-		    krb5_boolean *valid) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    krb5_boolean *valid) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
     
 krb5_error_code KRB5_CALLCONV
     krb5_c_checksum_length
     (krb5_context context, krb5_cksumtype cksumtype,
-		    size_t *length) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    size_t *length) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
     krb5_c_keyed_checksum_types
     (krb5_context context, krb5_enctype enctype, 
-		    unsigned int *count, krb5_cksumtype **cksumtypes) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    unsigned int *count, krb5_cksumtype **cksumtypes) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #define KRB5_KEYUSAGE_AS_REQ_PA_ENC_TS		1
 #define KRB5_KEYUSAGE_KDC_REP_TICKET		2
@@ -618,13 +618,13 @@
 #define KRB5_KEYUSAGE_PA_REFERRAL		26 /* XXX note conflict with above */
 
 krb5_boolean KRB5_CALLCONV krb5_c_valid_enctype
-	(krb5_enctype ktype) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_enctype ktype) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_boolean KRB5_CALLCONV krb5_c_valid_cksumtype
-	(krb5_cksumtype ctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_cksumtype ctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_boolean KRB5_CALLCONV krb5_c_is_coll_proof_cksum
-	(krb5_cksumtype ctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_cksumtype ctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_boolean KRB5_CALLCONV krb5_c_is_keyed_cksum
-	(krb5_cksumtype ctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_cksumtype ctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #ifdef KRB5_OLD_CRYPTO
 /*
@@ -637,66 +637,66 @@
 		krb5_pointer outptr,
 		size_t size,
 		krb5_encrypt_block * eblock,
-		krb5_pointer ivec) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_pointer ivec) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_decrypt
 	(krb5_context context,
 		krb5_const_pointer inptr,
 		krb5_pointer outptr,
 		size_t size,
 		krb5_encrypt_block * eblock,
-		krb5_pointer ivec) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_pointer ivec) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_process_key
 	(krb5_context context,
 		krb5_encrypt_block * eblock,
-		const krb5_keyblock * key) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		const krb5_keyblock * key) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_finish_key
 	(krb5_context context,
-		krb5_encrypt_block * eblock) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_encrypt_block * eblock) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_string_to_key
 	(krb5_context context,
 		const krb5_encrypt_block * eblock,
 		krb5_keyblock * keyblock,
 		const krb5_data * data,
-		const krb5_data * salt) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		const krb5_data * salt) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_init_random_key
 	(krb5_context context,
 		const krb5_encrypt_block * eblock,
 		const krb5_keyblock * keyblock,
-		krb5_pointer * ptr) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_pointer * ptr) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_finish_random_key
 	(krb5_context context,
 		const krb5_encrypt_block * eblock,
-		krb5_pointer * ptr) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_pointer * ptr) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_random_key
 	(krb5_context context,
 		const krb5_encrypt_block * eblock,
 		krb5_pointer ptr,
-		krb5_keyblock ** keyblock) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keyblock ** keyblock) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_enctype KRB5_CALLCONV krb5_eblock_enctype
 	(krb5_context context,
-		const krb5_encrypt_block * eblock) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		const krb5_encrypt_block * eblock) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_use_enctype
 	(krb5_context context,
 		krb5_encrypt_block * eblock,
-		krb5_enctype enctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_enctype enctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 size_t KRB5_CALLCONV krb5_encrypt_size
 	(size_t length,
-		krb5_enctype crypto) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_enctype crypto) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 size_t KRB5_CALLCONV krb5_checksum_size
 	(krb5_context context,
-		krb5_cksumtype ctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_cksumtype ctype) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_calculate_checksum
 	(krb5_context context,
 		krb5_cksumtype ctype,
 		krb5_const_pointer in, size_t in_length,
 		krb5_const_pointer seed, size_t seed_length,
-		krb5_checksum * outcksum) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_checksum * outcksum) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_verify_checksum
 	(krb5_context context,
 		krb5_cksumtype ctype,
 		const krb5_checksum * cksum,
 		krb5_const_pointer in, size_t in_length,
-		krb5_const_pointer seed, size_t seed_length) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_const_pointer seed, size_t seed_length) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #endif /* KRB5_OLD_CRYPTO */
 
@@ -1223,7 +1223,7 @@
 
 typedef krb5_error_code 
 (KRB5_CALLCONV * krb5_mk_req_checksum_func) (krb5_context, krb5_auth_context , void *,
-			       krb5_data **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+			       krb5_data **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*
  * end "safepriv.h"
@@ -1264,103 +1264,103 @@
 #define KRB5_TC_NOTICKET                0x00000002
 
 const char * KRB5_CALLCONV
-krb5_cc_get_name (krb5_context context, krb5_ccache cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cc_get_name (krb5_context context, krb5_ccache cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cc_gen_new (krb5_context context, krb5_ccache *cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cc_gen_new (krb5_context context, krb5_ccache *cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_initialize(krb5_context context, krb5_ccache cache,
-		   krb5_principal principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		   krb5_principal principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cc_destroy (krb5_context context, krb5_ccache cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cc_destroy (krb5_context context, krb5_ccache cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cc_close (krb5_context context, krb5_ccache cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cc_close (krb5_context context, krb5_ccache cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_store_cred (krb5_context context, krb5_ccache cache,
-		    krb5_creds *creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    krb5_creds *creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_retrieve_cred (krb5_context context, krb5_ccache cache,
 		       krb5_flags flags, krb5_creds *mcreds,
-		       krb5_creds *creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		       krb5_creds *creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_get_principal (krb5_context context, krb5_ccache cache,
-		       krb5_principal *principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		       krb5_principal *principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_start_seq_get (krb5_context context, krb5_ccache cache,
-		       krb5_cc_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		       krb5_cc_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_next_cred (krb5_context context, krb5_ccache cache,
-		   krb5_cc_cursor *cursor, krb5_creds *creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		   krb5_cc_cursor *cursor, krb5_creds *creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_end_seq_get (krb5_context context, krb5_ccache cache,
-		     krb5_cc_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		     krb5_cc_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_remove_cred (krb5_context context, krb5_ccache cache, krb5_flags flags,
-		     krb5_creds *creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		     krb5_creds *creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cc_set_flags (krb5_context context, krb5_ccache cache, krb5_flags flags) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cc_set_flags (krb5_context context, krb5_ccache cache, krb5_flags flags) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 const char * KRB5_CALLCONV
-krb5_cc_get_type (krb5_context context, krb5_ccache cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cc_get_type (krb5_context context, krb5_ccache cache) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cc_move (krb5_context context, krb5_ccache src, krb5_ccache dst) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cc_move (krb5_context context, krb5_ccache src, krb5_ccache dst) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_last_change_time (
     krb5_context context, 
     krb5_ccache ccache, 
-    krb5_timestamp *change_time) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+    krb5_timestamp *change_time) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cc_lock (krb5_context context, krb5_ccache ccache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cc_lock (krb5_context context, krb5_ccache ccache) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cc_unlock (krb5_context context, krb5_ccache ccache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cc_unlock (krb5_context context, krb5_ccache ccache) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_cache_match (krb5_context context,
 		     krb5_principal client,
-		     krb5_ccache *id) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		     krb5_ccache *id) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cccol_cursor_new(krb5_context context, krb5_cccol_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cccol_cursor_new(krb5_context context, krb5_cccol_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cccol_cursor_next(
     krb5_context context,
     krb5_cccol_cursor cursor,
-    krb5_ccache *ccache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+    krb5_ccache *ccache) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cccol_cursor_free(krb5_context context, krb5_cccol_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cccol_cursor_free(krb5_context context, krb5_cccol_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cccol_last_change_time(krb5_context context, krb5_timestamp *change_time) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cccol_last_change_time(krb5_context context, krb5_timestamp *change_time) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cccol_lock(krb5_context context) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cccol_lock(krb5_context context) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
-krb5_cccol_unlock(krb5_context context) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_cccol_unlock(krb5_context context) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_new_unique(
     krb5_context context,
     const char *type,
     const char *hint,
-    krb5_ccache *id) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+    krb5_ccache *id) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*
  * end "ccache.h"
@@ -1399,25 +1399,25 @@
 typedef struct _krb5_kt *krb5_keytab;
 
 const char * KRB5_CALLCONV
-krb5_kt_get_type (krb5_context, krb5_keytab keytab) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_kt_get_type (krb5_context, krb5_keytab keytab) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
 krb5_kt_get_name(krb5_context context, krb5_keytab keytab, char *name,
-		 unsigned int namelen) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		 unsigned int namelen) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
-krb5_kt_close(krb5_context context, krb5_keytab keytab) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_kt_close(krb5_context context, krb5_keytab keytab) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
 krb5_kt_get_entry(krb5_context context, krb5_keytab keytab,
 		  krb5_const_principal principal, krb5_kvno vno,
-		  krb5_enctype enctype, krb5_keytab_entry *entry) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		  krb5_enctype enctype, krb5_keytab_entry *entry) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
 krb5_kt_start_seq_get(krb5_context context, krb5_keytab keytab,
-		      krb5_kt_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		      krb5_kt_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
 krb5_kt_next_entry(krb5_context context, krb5_keytab keytab,
-		   krb5_keytab_entry *entry, krb5_kt_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		   krb5_keytab_entry *entry, krb5_kt_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
 krb5_kt_end_seq_get(krb5_context context, krb5_keytab keytab,
-		    krb5_kt_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		    krb5_kt_cursor *cursor) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*
  * end "keytab.h"
@@ -1428,23 +1428,23 @@
  */
 
 krb5_error_code KRB5_CALLCONV krb5_init_context
-	(krb5_context *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_init_secure_context
-	(krb5_context *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_context
-	(krb5_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_context
-	(krb5_context, krb5_context *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_context *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV 
 krb5_set_default_tgs_enctypes
 	(krb5_context,
-		const krb5_enctype *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		const krb5_enctype *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_get_permitted_enctypes
-	(krb5_context, krb5_enctype **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_enctype **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
-krb5_boolean KRB5_CALLCONV krb5_is_thread_safe(void) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_boolean KRB5_CALLCONV krb5_is_thread_safe(void) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /* libkrb.spec */
 
@@ -1452,11 +1452,11 @@
 krb5_server_decrypt_ticket_keytab
   	(krb5_context context,
                 const krb5_keytab kt,
-                krb5_ticket  *ticket) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+                krb5_ticket  *ticket) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV krb5_free_tgt_creds
 	(krb5_context,
-	 krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework"); /* XXX too hard to do with const */
+	 krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac); /* XXX too hard to do with const */
 
 #define	KRB5_GC_USER_USER	1	/* want user-user ticket */
 #define	KRB5_GC_CACHED		2	/* want cached ticket only */
@@ -1466,19 +1466,19 @@
 		krb5_flags,
 		krb5_ccache,
 		krb5_creds *,
-		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_get_credentials_validate
 	(krb5_context,
 		krb5_flags,
 		krb5_ccache,
 		krb5_creds *,
-		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_get_credentials_renew
 	(krb5_context,
 		krb5_flags,
 		krb5_ccache,
 		krb5_creds *,
-		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_mk_req
 	(krb5_context,
 		krb5_auth_context *,
@@ -1487,47 +1487,47 @@
 		char *,
 		krb5_data *,
 		krb5_ccache,
-		krb5_data * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_data * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_mk_req_extended
 	(krb5_context,
 		krb5_auth_context *,
 		krb5_flags,
 		krb5_data *,
 		krb5_creds *,
-		krb5_data * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_data * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_mk_rep
 	(krb5_context,
 		krb5_auth_context,
-		krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_rd_rep
 	(krb5_context,
 		krb5_auth_context,
 		const krb5_data *,
-		krb5_ap_rep_enc_part **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_ap_rep_enc_part **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_mk_error
 	(krb5_context,
 		const krb5_error *,
-		krb5_data * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_data * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_rd_error
 	(krb5_context,
 		const krb5_data *,
-		krb5_error ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_error ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_rd_safe
 	(krb5_context,
 		krb5_auth_context,
 		const krb5_data *,
 		krb5_data *,
-		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_rd_priv
 	(krb5_context,
 		krb5_auth_context,
 		const krb5_data *,
 		krb5_data *,
-		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_parse_name
 	(krb5_context,
 		const char *,
-		krb5_principal * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_principal * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 #define KRB5_PRINCIPAL_PARSE_NO_REALM		0x1
 #define KRB5_PRINCIPAL_PARSE_REQUIRE_REALM	0x2
 #define KRB5_PRINCIPAL_PARSE_ENTERPRISE		0x4
@@ -1535,16 +1535,16 @@
 	(krb5_context,
 		const char *,
 		int,
-		krb5_principal * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_principal * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_unparse_name
 	(krb5_context,
 		krb5_const_principal,
-		char ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		char ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_unparse_name_ext
 	(krb5_context,
 		krb5_const_principal,
 		char **,
-		unsigned int *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		unsigned int *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 #define KRB5_PRINCIPAL_UNPARSE_SHORT		0x1
 #define KRB5_PRINCIPAL_UNPARSE_NO_REALM		0x2
 #define KRB5_PRINCIPAL_UNPARSE_DISPLAY		0x4
@@ -1552,40 +1552,40 @@
 	(krb5_context,
 		krb5_const_principal,
 		int,
-		char **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		char **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_unparse_name_flags_ext
 	(krb5_context,
 		krb5_const_principal,
 		int,
 		char **,
-		unsigned int *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		unsigned int *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_set_principal_realm
-	(krb5_context, krb5_principal, const char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_principal, const char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_boolean KRB5_CALLCONV_WRONG krb5_address_search
 	(krb5_context,
 		const krb5_address *,
-		krb5_address * const *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_address * const *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_boolean KRB5_CALLCONV krb5_address_compare
 	(krb5_context,
 		const krb5_address *,
-		const krb5_address *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		const krb5_address *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 int KRB5_CALLCONV krb5_address_order
 	(krb5_context,
 		const krb5_address *,
-		const krb5_address *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		const krb5_address *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_boolean KRB5_CALLCONV krb5_realm_compare
 	(krb5_context,
 		krb5_const_principal,
-		krb5_const_principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_const_principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_boolean KRB5_CALLCONV krb5_principal_compare
 	(krb5_context,
 		krb5_const_principal,
-		krb5_const_principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_const_principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV  krb5_init_keyblock
 		(krb5_context, krb5_enctype enctype,
-		size_t length, krb5_keyblock **out) KERBEROS_APPLE_DEPRECATED("use GSS.framework"); 
+		size_t length, krb5_keyblock **out) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
   		/* Initialize a new keyblock and allocate storage
 		 * for the contents of the key, which will be freed along
 		 * with the keyblock when krb5_free_keyblock is called.
@@ -1595,48 +1595,48 @@
 krb5_error_code KRB5_CALLCONV krb5_copy_keyblock
 	(krb5_context,
 		const krb5_keyblock *,
-		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_keyblock_contents
 	(krb5_context,
 		const krb5_keyblock *,
-		krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_creds
 	(krb5_context,
 		const krb5_creds *,
-		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_data
 	(krb5_context,
 		const krb5_data *,
-		krb5_data **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_data **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_principal
 	(krb5_context,
 		krb5_const_principal,
-		krb5_principal *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_principal *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_addresses
 	(krb5_context,
 		krb5_address * const *,
-		krb5_address ***) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_address ***) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_ticket
 	(krb5_context,
 		const krb5_ticket *,
-		krb5_ticket **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_ticket **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_authdata
 	(krb5_context,
 		krb5_authdata * const *,
-		krb5_authdata ***) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_authdata ***) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_authenticator
 	(krb5_context,
 		const krb5_authenticator *,
-		krb5_authenticator **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_authenticator **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_copy_checksum
 	(krb5_context,
 		const krb5_checksum *,
-		krb5_checksum **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_checksum **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_get_server_rcache
 	(krb5_context,
-		const krb5_data *, krb5_rcache *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		const krb5_data *, krb5_rcache *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV_C krb5_build_principal_ext
-	(krb5_context, krb5_principal *, unsigned int, const char *, ...) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_principal *, unsigned int, const char *, ...) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV_C krb5_build_principal
 	(krb5_context, krb5_principal *, unsigned int, const char *, ...)
 #if __GNUC__ >= 4
@@ -1646,27 +1646,27 @@
 #if KRB5_DEPRECATED
 KRB5_ATTR_DEPRECATED krb5_error_code KRB5_CALLCONV krb5_build_principal_va
 	(krb5_context,
-		krb5_principal, unsigned int, const char *, va_list) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_principal, unsigned int, const char *, va_list) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 #endif
 
 /* Version of krb5_build_principal_va which allocates krb5_principal_data */
 krb5_error_code KRB5_CALLCONV krb5_build_principal_alloc_va
-        (krb5_context, krb5_principal *, unsigned int, const char *, va_list) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+        (krb5_context, krb5_principal *, unsigned int, const char *, va_list) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_425_conv_principal
 	(krb5_context,
 		const char *name,
 		const char *instance, const char *realm,
-		krb5_principal *princ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_principal *princ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_524_conv_principal
 	(krb5_context context, krb5_const_principal princ, 
-		char *name, char *inst, char *realm) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		char *name, char *inst, char *realm) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 struct credentials;
 int KRB5_CALLCONV krb5_524_convert_creds
 	(krb5_context context, krb5_creds *v5creds,
-	 struct credentials *v4creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	 struct credentials *v4creds) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 #if KRB5_DEPRECATED
 #define krb524_convert_creds_kdc krb5_524_convert_creds
 #define krb524_init_ets(x) (0)
@@ -1676,144 +1676,144 @@
 krb5_error_code KRB5_CALLCONV krb5_kt_resolve
 	(krb5_context,
 		const char *,
-		krb5_keytab * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keytab * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_kt_default_name
 	(krb5_context,
 		char *,
-		int ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_kt_default
 	(krb5_context,
-		krb5_keytab * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keytab * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_free_keytab_entry_contents
 	(krb5_context,
-		krb5_keytab_entry * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keytab_entry * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 /* remove and add are functions, so that they can return NOWRITE
    if not a writable keytab */
 krb5_error_code KRB5_CALLCONV krb5_kt_remove_entry
 	(krb5_context,
 		krb5_keytab,
-		krb5_keytab_entry * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keytab_entry * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_kt_add_entry
 	(krb5_context,
 		krb5_keytab,
-		krb5_keytab_entry * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keytab_entry * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV_WRONG krb5_principal2salt
 	(krb5_context,
-		krb5_const_principal, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_const_principal, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 /* librc.spec--see rcache.h */
 
 /* libcc.spec */
 krb5_error_code KRB5_CALLCONV krb5_cc_resolve
 	(krb5_context,
 		const char *,
-		krb5_ccache * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_ccache * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 const char * KRB5_CALLCONV krb5_cc_default_name
-	(krb5_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_cc_set_default_name
-	(krb5_context, const char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, const char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_cc_default
 	(krb5_context,
-		krb5_ccache *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_ccache *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_cc_copy_creds
 	(krb5_context context,
 			krb5_ccache incc,
-			krb5_ccache outcc) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+			krb5_ccache outcc) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 			
 krb5_error_code KRB5_CALLCONV
 krb5_cc_get_config(krb5_context, krb5_ccache,
 		   krb5_const_principal,
-		   const char *, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		   const char *, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_cc_set_config(krb5_context, krb5_ccache,
 		   krb5_const_principal,
-		   const char *, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		   const char *, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_boolean KRB5_CALLCONV
 krb5_is_config_principal(krb5_context,
-			 krb5_const_principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+			 krb5_const_principal) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /* krb5_free.c */
 void KRB5_CALLCONV krb5_free_principal
-	(krb5_context, krb5_principal ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_principal ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_authenticator
-	(krb5_context, krb5_authenticator * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_authenticator * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_addresses
-	(krb5_context, krb5_address ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_address ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_authdata
-	(krb5_context, krb5_authdata ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_authdata ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_ticket
-	(krb5_context, krb5_ticket * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_ticket * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_error
-	(krb5_context, krb5_error * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_error * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_creds
-	(krb5_context, krb5_creds *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_creds *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_cred_contents
-	(krb5_context, krb5_creds *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_creds *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_checksum
-	(krb5_context, krb5_checksum *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_checksum *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_checksum_contents
-	(krb5_context, krb5_checksum *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_checksum *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_keyblock
-	(krb5_context, krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_keyblock_contents
-	(krb5_context, krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_ap_rep_enc_part
-	(krb5_context, krb5_ap_rep_enc_part *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_ap_rep_enc_part *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_data
-	(krb5_context, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_data_contents
-	(krb5_context, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_unparsed_name
-	(krb5_context, char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_cksumtypes
-	(krb5_context, krb5_cksumtype *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_cksumtype *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /* From krb5/os but needed but by the outside world */
 krb5_error_code KRB5_CALLCONV krb5_us_timeofday
 	(krb5_context,
 		krb5_timestamp *,
-		krb5_int32 * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_int32 * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_timeofday
 	(krb5_context,
-		krb5_timestamp * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_timestamp * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 		 /* get all the addresses of this host */
 krb5_error_code KRB5_CALLCONV krb5_os_localaddr
 	(krb5_context,
-		krb5_address ***) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_address ***) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_get_default_realm
 	(krb5_context,
-		 char ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		 char ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_set_default_realm
 	(krb5_context,
-		   const char * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		   const char * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV krb5_free_default_realm
 	(krb5_context,
-		   char * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		   char * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_sname_to_principal
 	(krb5_context,
 		const char *,
 		   const char *,
 		   krb5_int32,
-		   krb5_principal *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		   krb5_principal *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
 krb5_change_password
 	(krb5_context context, krb5_creds *creds, char *newpw,
 			int *result_code, krb5_data *result_code_string,
-			krb5_data *result_string) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+			krb5_data *result_string) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
 krb5_set_password
 	(krb5_context context, krb5_creds *creds, char *newpw, krb5_principal change_password_for,
-			int *result_code, krb5_data *result_code_string, krb5_data *result_string) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+			int *result_code, krb5_data *result_code_string, krb5_data *result_string) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV
 krb5_set_password_using_ccache
 	(krb5_context context, krb5_ccache ccache, char *newpw, krb5_principal change_password_for,
-			int *result_code, krb5_data *result_code_string, krb5_data *result_string) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+			int *result_code, krb5_data *result_code_string, krb5_data *result_string) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_get_profile
-	(krb5_context, struct _profile_t * /* profile_t */ *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, struct _profile_t * /* profile_t */ *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #if KRB5_DEPRECATED
 KRB5_ATTR_DEPRECATED krb5_error_code KRB5_CALLCONV krb5_get_in_tkt
@@ -1835,7 +1835,7 @@
 		krb5_const_pointer,
 		krb5_creds *,
 		krb5_ccache,
-		krb5_kdc_rep ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_kdc_rep ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 KRB5_ATTR_DEPRECATED krb5_error_code KRB5_CALLCONV krb5_get_in_tkt_with_password
 	(krb5_context,
@@ -1846,7 +1846,7 @@
 		const char *,
 		krb5_ccache,
 		krb5_creds *,
-		krb5_kdc_rep ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_kdc_rep ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 KRB5_ATTR_DEPRECATED krb5_error_code KRB5_CALLCONV krb5_get_in_tkt_with_skey
 	(krb5_context,
@@ -1857,7 +1857,7 @@
 		const krb5_keyblock *,
 		krb5_ccache,
 		krb5_creds *,
-		krb5_kdc_rep ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_kdc_rep ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 KRB5_ATTR_DEPRECATED krb5_error_code KRB5_CALLCONV krb5_get_in_tkt_with_keytab
 	(krb5_context,
@@ -1868,7 +1868,7 @@
 		krb5_keytab,
 		krb5_ccache,
 		krb5_creds *,
-		krb5_kdc_rep ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_kdc_rep ** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 #endif /* KRB5_DEPRECATED */
 
 krb5_error_code KRB5_CALLCONV krb5_rd_req
@@ -1878,7 +1878,7 @@
 		krb5_const_principal,
 		krb5_keytab,
 		krb5_flags *,
-		krb5_ticket **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_ticket **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_kt_read_service_key
 	(krb5_context,
@@ -1886,19 +1886,19 @@
 		krb5_principal,
 		krb5_kvno,
 		krb5_enctype,
-		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_mk_safe
 	(krb5_context,
 		krb5_auth_context,
 		const krb5_data *,
 		krb5_data *,
-		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_mk_priv
 	(krb5_context,
 		krb5_auth_context,
 		const krb5_data *,
 		krb5_data *,
-		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_sendauth 
 	(krb5_context,
@@ -1913,7 +1913,7 @@
 		krb5_ccache,
 		krb5_error **,
 		krb5_ap_rep_enc_part **,
-		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_creds **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 	
 krb5_error_code KRB5_CALLCONV krb5_recvauth
 	(krb5_context,
@@ -1923,7 +1923,7 @@
 		krb5_principal,
 		krb5_int32, 
 		krb5_keytab,
-		krb5_ticket **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_ticket **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_recvauth_version
 	(krb5_context,
 		krb5_auth_context *,
@@ -1932,28 +1932,28 @@
 		krb5_int32, 
 		krb5_keytab,
 		krb5_ticket **,
-		krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_mk_ncred
 	(krb5_context,
 		krb5_auth_context,
 		krb5_creds **,
 		krb5_data **,
-		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_mk_1cred
 	(krb5_context,
 		krb5_auth_context,
 		krb5_creds *,
 		krb5_data **,
-		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_rd_cred
 	(krb5_context,
 		krb5_auth_context,
 		krb5_data *,
 		krb5_creds ***,
-		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_replay_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_fwd_tgt_creds
 	(krb5_context, 
@@ -1963,116 +1963,116 @@
 		krb5_principal, 
 		krb5_ccache,
 		int forwardable,
-		krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");	
+		krb5_data *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_init
 	(krb5_context,
-		krb5_auth_context *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_auth_context *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_free
 	(krb5_context,
-		krb5_auth_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_auth_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_setflags
 	(krb5_context,
 		krb5_auth_context,
-		krb5_int32) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_int32) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_getflags
 	(krb5_context,
 		krb5_auth_context,
-		krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_auth_con_set_checksum_func (krb5_context, krb5_auth_context,
-				 krb5_mk_req_checksum_func, void *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+				 krb5_mk_req_checksum_func, void *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_auth_con_get_checksum_func( krb5_context, krb5_auth_context,
-				 krb5_mk_req_checksum_func *, void **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+				 krb5_mk_req_checksum_func *, void **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV_WRONG krb5_auth_con_setaddrs
 	(krb5_context,
 		krb5_auth_context,
 		krb5_address *,
-		krb5_address *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_address *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_getaddrs
 	(krb5_context,
 		krb5_auth_context,
 		krb5_address **,
-		krb5_address **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_address **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_setports
 	(krb5_context,
 		krb5_auth_context,
 		krb5_address *,
-		krb5_address *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_address *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_setuseruserkey
 	(krb5_context,
 		krb5_auth_context,
-		krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_getkey
 	(krb5_context,
 		krb5_auth_context,
-		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_getsendsubkey(
-    krb5_context, krb5_auth_context, krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+    krb5_context, krb5_auth_context, krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_getrecvsubkey(
-    krb5_context, krb5_auth_context, krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+    krb5_context, krb5_auth_context, krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_setsendsubkey(
-    krb5_context, krb5_auth_context, krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+    krb5_context, krb5_auth_context, krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_setrecvsubkey(
-    krb5_context, krb5_auth_context, krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+    krb5_context, krb5_auth_context, krb5_keyblock *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #if KRB5_DEPRECATED
 KRB5_ATTR_DEPRECATED krb5_error_code KRB5_CALLCONV krb5_auth_con_getlocalsubkey
 	(krb5_context,
 		krb5_auth_context,
-		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 KRB5_ATTR_DEPRECATED krb5_error_code KRB5_CALLCONV krb5_auth_con_getremotesubkey
 	(krb5_context,
 		krb5_auth_context,
-		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_keyblock **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 #endif
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_getlocalseqnumber
 	(krb5_context,
 		krb5_auth_context,
-		krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_getremoteseqnumber
 	(krb5_context,
 		krb5_auth_context,
-		krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #if KRB5_DEPRECATED
 KRB5_ATTR_DEPRECATED krb5_error_code KRB5_CALLCONV krb5_auth_con_initivector
 	(krb5_context,
-		krb5_auth_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_auth_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 #endif
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_setrcache
 	(krb5_context,
 		krb5_auth_context,
-		krb5_rcache) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_rcache) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV_WRONG krb5_auth_con_getrcache
 	(krb5_context,
 		krb5_auth_context,
-		krb5_rcache *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_rcache *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_auth_con_getauthenticator
 	(krb5_context,
 		krb5_auth_context,
-		krb5_authenticator **) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_authenticator **) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #define KRB5_REALM_BRANCH_CHAR '.'
 
@@ -2089,55 +2089,55 @@
 		const char *,
 		const char *,
 		char *,
-		unsigned int * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		unsigned int * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_aname_to_localname
 	(krb5_context,
 		krb5_const_principal,
 		int,
-		char * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		char * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_get_host_realm
 	(krb5_context,
 		const char *,
-		char *** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		char *** ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_free_host_realm
 	(krb5_context,
-		char * const * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		char * const * ) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_boolean KRB5_CALLCONV krb5_kuserok
 	(krb5_context,
-		krb5_principal, const char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_principal, const char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_auth_con_genaddrs
 	(krb5_context,
 		krb5_auth_context,
-		int, int) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int, int) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_set_real_time
-	(krb5_context, krb5_timestamp, krb5_int32) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_timestamp, krb5_int32) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV krb5_get_time_offsets
-	(krb5_context, krb5_timestamp *, krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context, krb5_timestamp *, krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /* str_conv.c */
 krb5_error_code KRB5_CALLCONV krb5_string_to_enctype
-	(char *, krb5_enctype *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(char *, krb5_enctype *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_string_to_salttype
-	(char *, krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(char *, krb5_int32 *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_string_to_cksumtype
-	(char *, krb5_cksumtype *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(char *, krb5_cksumtype *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_string_to_timestamp
-	(char *, krb5_timestamp *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(char *, krb5_timestamp *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_string_to_deltat
-	(char *, krb5_deltat *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(char *, krb5_deltat *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_enctype_to_string
-	(krb5_enctype, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_enctype, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_salttype_to_string
-	(krb5_int32, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_int32, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_cksumtype_to_string
-	(krb5_cksumtype, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_cksumtype, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_timestamp_to_string
-	(krb5_timestamp, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_timestamp, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_timestamp_to_sfstring
-	(krb5_timestamp, char *, size_t, char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_timestamp, char *, size_t, char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 krb5_error_code KRB5_CALLCONV krb5_deltat_to_string
-	(krb5_deltat, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_deltat, char *, size_t) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 
 
@@ -2161,7 +2161,7 @@
 					     const char *name,
 					     const char *banner,
 					     int num_prompts,
-					     krb5_prompt prompts[]) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+					     krb5_prompt prompts[]) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 
 krb5_error_code KRB5_CALLCONV
@@ -2170,7 +2170,7 @@
 		const char *name,
 		const char *banner,
 		int num_prompts,
-		krb5_prompt prompts[]) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_prompt prompts[]) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 typedef struct _krb5_get_init_creds_opt {
     krb5_flags flags;
@@ -2201,68 +2201,68 @@
 krb5_error_code KRB5_CALLCONV
 krb5_get_init_creds_opt_alloc
 (krb5_context context,
-		krb5_get_init_creds_opt **opt) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_get_init_creds_opt **opt) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_free
 (krb5_context context,
-		krb5_get_init_creds_opt *opt) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_get_init_creds_opt *opt) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_init
-(krb5_get_init_creds_opt *opt) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+(krb5_get_init_creds_opt *opt) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_tkt_life
 (krb5_get_init_creds_opt *opt,
-		krb5_deltat tkt_life) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_deltat tkt_life) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_renew_life
 (krb5_get_init_creds_opt *opt,
-		krb5_deltat renew_life) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_deltat renew_life) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_forwardable
 (krb5_get_init_creds_opt *opt,
-		int forwardable) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int forwardable) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_proxiable
 (krb5_get_init_creds_opt *opt,
-		int proxiable) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int proxiable) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_canonicalize
 (krb5_get_init_creds_opt *opt,
-		int canonicalize) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int canonicalize) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_etype_list
 (krb5_get_init_creds_opt *opt,
 		krb5_enctype *etype_list,
-		int etype_list_length) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int etype_list_length) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_address_list
 (krb5_get_init_creds_opt *opt,
-		krb5_address **addresses) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_address **addresses) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_preauth_list
 (krb5_get_init_creds_opt *opt,
 		krb5_preauthtype *preauth_list,
-		int preauth_list_length) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int preauth_list_length) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_salt
 (krb5_get_init_creds_opt *opt,
-		krb5_data *salt) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_data *salt) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_get_init_creds_opt_set_change_password_prompt
 (krb5_get_init_creds_opt *opt,
-		int prompt) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int prompt) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /* Generic preauth option attribute/value pairs */
 typedef struct _krb5_gic_opt_pa_data {
@@ -2283,16 +2283,16 @@
 		(krb5_context context,
 		krb5_get_init_creds_opt *opt,
 		const char *attr,
-		const char *value) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		const char *value) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 typedef krb5_error_code
-(*krb5_gic_process_last_req)(krb5_context, krb5_last_req_entry **, void *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+(*krb5_gic_process_last_req)(krb5_context, krb5_last_req_entry **, void *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_get_init_creds_opt_set_process_last_req(krb5_context,
 					     krb5_get_init_creds_opt *,
 					     krb5_gic_process_last_req,
-					     void *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+					     void *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 
 krb5_error_code KRB5_CALLCONV
@@ -2305,7 +2305,7 @@
 		void *data,
 		krb5_deltat start_time,
 		char *in_tkt_service,
-		krb5_get_init_creds_opt *k5_gic_options) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_get_init_creds_opt *k5_gic_options) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_get_init_creds_keytab
@@ -2315,7 +2315,7 @@
 		krb5_keytab arg_keytab,
 		krb5_deltat start_time,
 		char *in_tkt_service,
-		krb5_get_init_creds_opt *k5_gic_options) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_get_init_creds_opt *k5_gic_options) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 typedef struct _krb5_verify_init_creds_opt {
     krb5_flags flags;
@@ -2326,11 +2326,11 @@
 
 void KRB5_CALLCONV
 krb5_verify_init_creds_opt_init
-(krb5_verify_init_creds_opt *k5_vic_options) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+(krb5_verify_init_creds_opt *k5_vic_options) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV
 krb5_verify_init_creds_opt_set_ap_req_nofail
 (krb5_verify_init_creds_opt *k5_vic_options,
-		int ap_req_nofail) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int ap_req_nofail) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_verify_init_creds
@@ -2339,7 +2339,7 @@
 		krb5_principal ap_req_server,
 		krb5_keytab ap_req_keytab,
 		krb5_ccache *ccache,
-		krb5_verify_init_creds_opt *k5_vic_options) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_verify_init_creds_opt *k5_vic_options) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_get_validated_creds
@@ -2347,7 +2347,7 @@
 		krb5_creds *creds,
 		krb5_principal client,
 		krb5_ccache ccache,
-		char *in_tkt_service) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		char *in_tkt_service) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_get_renewed_creds
@@ -2355,12 +2355,12 @@
 		krb5_creds *creds,
 		krb5_principal client,
 		krb5_ccache ccache,
-		char *in_tkt_service) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		char *in_tkt_service) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 krb5_error_code KRB5_CALLCONV
 krb5_decode_ticket
 (const krb5_data *code, 
-		krb5_ticket **rep) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		krb5_ticket **rep) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_appdefault_string
@@ -2369,7 +2369,7 @@
 	        const krb5_data *realm,
  		const char *option,
 		const char *default_value,
-		char ** ret_value) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		char ** ret_value) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 void KRB5_CALLCONV
 krb5_appdefault_boolean
@@ -2378,7 +2378,7 @@
 	        const krb5_data *realm,
  		const char *option,
 		int default_value,
-		int *ret_value) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+		int *ret_value) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /*
  * Prompter enhancements
@@ -2392,7 +2392,7 @@
 typedef krb5_int32 krb5_prompt_type;
 
 krb5_prompt_type* KRB5_CALLCONV krb5_get_prompt_types
-	(krb5_context context) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+	(krb5_context context) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 /* Error reporting */
 void KRB5_CALLCONV_C
@@ -2418,11 +2418,11 @@
  * krb5_free_error_message.
  */
 const char * KRB5_CALLCONV
-krb5_get_error_message (krb5_context, krb5_error_code) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_get_error_message (krb5_context, krb5_error_code) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV
-krb5_free_error_message (krb5_context, const char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_free_error_message (krb5_context, const char *) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 void KRB5_CALLCONV
-krb5_clear_error_message (krb5_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework");
+krb5_clear_error_message (krb5_context) KERBEROS_APPLE_DEPRECATED("use GSS.framework") __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 
 #if TARGET_OS_MAC
diff -ruN /tmp/70810-24984/Kerberos.framework/Headers/locate_plugin.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/locate_plugin.h
--- /tmp/70810-24984/Kerberos.framework/Headers/locate_plugin.h	2019-06-05 16:45:50.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/locate_plugin.h	2019-05-18 18:21:32.000000000 -0700
@@ -30,6 +30,7 @@
 #ifndef KRB5_LOCATE_PLUGIN_H_INCLUDED
 #define KRB5_LOCATE_PLUGIN_H_INCLUDED
 #include <Kerberos/krb5.h>
+#include <sys/socket.h>
 
 enum locate_service_type {
     locate_service_kdc = 1,
diff -ruN /tmp/70810-24984/Kerberos.framework/Headers/preauth_plugin.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/preauth_plugin.h
--- /tmp/70810-24984/Kerberos.framework/Headers/preauth_plugin.h	2019-06-05 16:45:50.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Kerberos.framework/Headers/preauth_plugin.h	2019-06-01 13:49:34.000000000 -0700
@@ -107,7 +107,7 @@
  * define a new typedef here instead of making the existing one public to
  * isolate ourselves from potential future changes.
  */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_get_as_key_proc)(krb5_context,
 			   krb5_principal,
 			   krb5_enctype,
@@ -128,8 +128,8 @@
     krb5plugin_preauth_client_get_etype = 1,
     /* Free the data returned from krb5plugin_preauth_client_req_get_etype */
     krb5plugin_preauth_client_free_etype = 2
-};
-typedef krb5_error_code
+} __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_get_client_data_proc)(krb5_context,
 				struct _krb5_preauth_client_rock *,
 				krb5_int32 request_type,
@@ -141,17 +141,17 @@
  * may be called multiple times in case the plugin is used in
  * multiple contexts.  The returned context lives the lifetime of
  * the krb5_context */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_client_plugin_init_proc)(krb5_context context,
 				   void **plugin_context);
-typedef void
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) void
 (*preauth_client_plugin_fini_proc)(krb5_context context,
 				   void *plugin_context);
 
 /* A callback which returns flags indicating if the module is a "real" or
  * an "info" mechanism, and so on.  This function is called for each entry
  * in the client_pa_type_list. */
-typedef int
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) int
 (*preauth_client_get_flags_proc)(krb5_context context,
 				 krb5_preauthtype pa_type);
 
@@ -160,11 +160,11 @@
  * request_fini function is called when processing of the request is
  * complete.  This is optional.  It may be called multiple times in
  * the lifetime of a krb5_context. */
-typedef void
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) void
 (*preauth_client_request_init_proc)(krb5_context context,
 				    void *plugin_context,
 				    void **request_context);
-typedef void
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) void
 (*preauth_client_request_fini_proc)(krb5_context context,
 				    void *plugin_context,
 				    void *request_context);
@@ -177,7 +177,7 @@
  * NOTE! the encoded_previous_request will be NULL the first time this
  * function is called, because it is expected to only ever contain the data
  * obtained from a previous call to this function. */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_client_process_proc)(krb5_context context,
 			       void *plugin_context,
 			       void *request_context,
@@ -201,7 +201,7 @@
  * try to recover from the given error.  If this function is not NULL, and
  * it stores data in out_pa_data which is different data from the contents
  * of in_pa_data, then the client library will retransmit the request. */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_client_tryagain_proc)(krb5_context context,
 				void *plugin_context,
 				void *request_context,
@@ -227,7 +227,7 @@
  * The attr and value information supplied should be copied locally by
  * the module if it wishes to reference it after returning from this call.
  */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_client_supply_gic_opts_proc)(krb5_context context,
 				       void *plugin_context,
 				       krb5_get_init_creds_opt *opt,
@@ -240,7 +240,7 @@
  * versions of the table will add either more callbacks or more arguments to
  * callbacks, and in both cases we'll be able to wrap the v0 functions.
  */
-typedef struct krb5plugin_preauth_client_ftable_v1 {
+typedef struct __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5plugin_preauth_client_ftable_v1 {
     /* Not-usually-visible name. */
     char *name;
 
@@ -297,7 +297,7 @@
      */
     preauth_client_supply_gic_opts_proc gic_opts;
 
-} krb5plugin_preauth_client_ftable_v1;
+} krb5plugin_preauth_client_ftable_v1 __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 
 /***************************************************************************
@@ -329,7 +329,7 @@
     krb5plugin_preauth_request_body = 4
 };
 
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_get_entry_data_proc)(krb5_context,
 			       krb5_kdc_req *,
 			       struct _krb5_db_entry_new *,
@@ -337,13 +337,13 @@
 			       krb5_data **);
 
 /* Preauth plugin initialization function */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_server_init_proc)(krb5_context context,
 			    void **plugin_context,
 			    const char** realmnames);
 
 /* Preauth plugin cleanup function */
-typedef void
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) void
 (*preauth_server_fini_proc)(krb5_context context, void *plugin_context);
 
 /* Return the flags which the KDC should use for this module.  This is a
@@ -353,7 +353,7 @@
  * site administrator can force a particular preauthentication type to be
  * supported using only hardware).  This function is called for each entry
  * entry in the server_pa_type_list. */
-typedef int
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) int
 (*preauth_server_flags_proc)(krb5_context context, krb5_preauthtype patype);
 
 /* Get preauthentication data to send to the client as part of the "you
@@ -364,7 +364,7 @@
  * to create a context because we have no guarantee that the client will
  * ever call again (or that it will hit this server if it does), in which
  * case a context might otherwise hang around forever. */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_server_edata_proc)(krb5_context,
 			     krb5_kdc_req *request,
 			     struct _krb5_db_entry_new *client,
@@ -377,7 +377,7 @@
  * TKT_FLG_PRE_AUTH or TKT_FLG_HW_AUTH flag in the enc_tkt_reply's "flags"
  * field as appropriate, and returning nonzero on failure.  Can create
  * context data for consumption by the return_proc or freepa_proc below. */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_server_verify_proc)(krb5_context context,
 			      struct _krb5_db_entry_new *client,
 			      krb5_data *req_pkt,
@@ -395,7 +395,7 @@
  * the response, it can do so.  The module is expected (but not required,
  * if a preauth_server_free_reqcontext_proc is also provided) to free any
  * context data it saved in "pa_request_context". */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_server_return_proc)(krb5_context context,
 			      krb5_pa_data * padata,
 			      struct _krb5_db_entry_new *client,
@@ -412,7 +412,7 @@
 /* Free up the server-side per-request context, in cases where
  * server_return_proc() didn't or for whatever reason was not called.
  * Can be NULL. */
-typedef krb5_error_code
+typedef __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5_error_code
 (*preauth_server_free_reqcontext_proc)(krb5_context,
 				       void *pa_module_context,
 				       void **request_pa_context);
@@ -425,7 +425,7 @@
  * more arguments to callbacks, and in both cases we'll be able to wrap the v0
  * functions.
  */
-typedef struct krb5plugin_preauth_server_ftable_v1 {
+typedef struct __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac) krb5plugin_preauth_server_ftable_v1 {
     /* Not-usually-visible name. */
     char *name;
 
@@ -476,6 +476,6 @@
      * Can be NULL. */
     preauth_server_free_reqcontext_proc freepa_reqcontext_proc;
 
-} krb5plugin_preauth_server_ftable_v1;
+} krb5plugin_preauth_server_ftable_v1 __API_DEPRECATED("Use GSS.framework", macos(10.0, 10.8)) __API_UNAVAILABLE(uikitformac);
 
 #endif /* KRB5_PREAUTH_PLUGIN_H_INCLUDED */

```