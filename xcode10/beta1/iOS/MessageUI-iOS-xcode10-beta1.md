#MessageUI.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMailComposeViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMailComposeViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMailComposeViewController.h	2018-04-27 20:31:45.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMailComposeViewController.h	2018-05-31 01:41:12.000000000 -0700
@@ -29,7 +29,7 @@
     MFMailComposeResultSaved,
     MFMailComposeResultSent,
     MFMailComposeResultFailed
-} API_AVAILABLE(ios(3.0));
+} API_AVAILABLE(ios(3.0)) ;
 
 /*!
     @const      MFMailComposeErrorDomain
@@ -38,7 +38,7 @@
                 MFMailCompose API.  Valid error code values are declared in the <tt>MFMailComposeErrorCode</tt>
                 space.
 */
-extern NSErrorDomain const MFMailComposeErrorDomain API_AVAILABLE(ios(3.0));
+extern NSErrorDomain const MFMailComposeErrorDomain API_AVAILABLE(ios(3.0)) ;
 
 /*!
     @enum       MFMailComposeErrorCode
@@ -52,7 +52,7 @@
 typedef NS_ENUM(NSInteger, MFMailComposeErrorCode) {
     MFMailComposeErrorCodeSaveFailed,
     MFMailComposeErrorCodeSendFailed
-} API_AVAILABLE(ios(3.0));
+} API_AVAILABLE(ios(3.0)) ;
 
 @protocol MFMailComposeViewControllerDelegate;
 
@@ -65,7 +65,7 @@
                  of the user's composition completion and how they chose to complete the operation.<p>Prior to use, clients
                  should verify the user has set up the device for sending email via <tt>+[MFMailComposeViewController canSendMail]</tt>.
 */
-API_AVAILABLE(ios(3.0))
+API_AVAILABLE(ios(3.0)) 
 @interface MFMailComposeViewController : UINavigationController
 {
 @private
@@ -182,9 +182,8 @@
     @param      error        NSError indicating the failure reason if failure did occur.  This will be <tt>nil</tt> if
                              result did not indicate failure.
 */
-- (void)mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(nullable NSError *)error;
+- (void)mailComposeController:(MFMailComposeViewController *)controller didFinishWithResult:(MFMailComposeResult)result error:(nullable NSError *)error ;
 
 @end
 
 NS_ASSUME_NONNULL_END
-
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMessageComposeViewController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMessageComposeViewController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMessageComposeViewController.h	2018-04-27 20:30:37.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MessageUI.framework/Headers/MFMessageComposeViewController.h	2018-05-31 01:40:36.000000000 -0700
@@ -28,17 +28,17 @@
     MessageComposeResultCancelled,
     MessageComposeResultSent,
     MessageComposeResultFailed
-} API_AVAILABLE(ios(4.0));
+} API_AVAILABLE(ios(4.0)) ;
 
 /*!
  @constant  MFMessageComposeViewControllerAttachmentURL   The url for the given attachment.
 */
-extern NSString *const MFMessageComposeViewControllerAttachmentURL;
+extern NSString *const MFMessageComposeViewControllerAttachmentURL ;
 
 /*!
  @constant  MFMessageComposeViewControllerAttachmentAlternateFilename   The alternate filename for the given attachment.
  */
-extern NSString *const MFMessageComposeViewControllerAttachmentAlternateFilename;
+extern NSString *const MFMessageComposeViewControllerAttachmentAlternateFilename ;
 
 /*!
  @const      MFMessageComposeViewControllerTextMessageAvailabilityDidChangeNotification
@@ -46,7 +46,7 @@
  @discussion This notification is posted when the value of <tt>+[MFMessageComposeViewController canSendText]</tt>
              has changed. Clients should invalidate any caches and update UI as appropriate.
 */
-extern NSString *const MFMessageComposeViewControllerTextMessageAvailabilityDidChangeNotification API_AVAILABLE(ios(5.0));
+extern NSString *const MFMessageComposeViewControllerTextMessageAvailabilityDidChangeNotification API_AVAILABLE(ios(5.0)) ;
 
 /*!
  @const      MFMessageComposeViewControllerTextMessageAvailabilityKey
@@ -55,7 +55,7 @@
  @discussion The value of this key is an NSNumber containing a BOOL value. This value matches
              the result of <tt>+[MFMessageComposeViewController canSendText]</tt>.
 */
-extern NSString *const MFMessageComposeViewControllerTextMessageAvailabilityKey API_AVAILABLE(ios(5.0));
+extern NSString *const MFMessageComposeViewControllerTextMessageAvailabilityKey API_AVAILABLE(ios(5.0)) ;
 
 @class MSMessage;
 @protocol MFMessageComposeViewControllerDelegate;
@@ -71,7 +71,7 @@
 			  <p>Prior to use, clients should verify the user has set up the device for sending messages via
 			  <tt>+[MFMessageComposeViewController canSendText]</tt>.
  */
-API_AVAILABLE(ios(4.0))
+API_AVAILABLE(ios(4.0)) 
 @interface MFMessageComposeViewController : UINavigationController {
 }
 
@@ -199,7 +199,7 @@
  @param      controller   The MFMessageComposeViewController instance which is returning the result.
  @param      result       MessageComposeResult indicating how the user chose to complete the composition process.
  */
-- (void)messageComposeViewController:(MFMessageComposeViewController *)controller didFinishWithResult:(MessageComposeResult)result;
+- (void)messageComposeViewController:(MFMessageComposeViewController *)controller didFinishWithResult:(MessageComposeResult)result ;
 
 @end
 

```