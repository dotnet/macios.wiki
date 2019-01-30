#GameController.framework
https://github.com/xamarin/xamarin-macios/pull/5520

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h	2018-10-16 01:39:12.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h	2019-01-22 13:13:31.000000000 -0500
@@ -29,11 +29,19 @@
 
 @end
 
+typedef NS_ENUM(NSInteger, GCExtendedGamepadSnapshotDataVersion) {
+    GCExtendedGamepadSnapshotDataVersion1 = 0x0100,
+    GCExtendedGamepadSnapshotDataVersion2 = 0x0101
+};
+
+extern const GCExtendedGamepadSnapshotDataVersion GCCurrentExtendedGamepadSnapshotDataVersion;
+
 #pragma pack(push, 1)
 typedef struct {
-    // Standard information
-    uint16_t version; //0x0100
-    uint16_t size;    //sizeof(GCExtendedGamepadSnapShotDataV100) or larger
+    
+#pragma mark - GCExtendedGamepadSnapshotDataVersion1+
+    uint16_t version;
+    uint16_t size;
     
     // Extended gamepad data
     // Axes in the range [-1.0, 1.0]
@@ -57,8 +65,63 @@
     // Buttons in the range [0.0, 1.0]
     float leftTrigger;
     float rightTrigger;
+    
+#pragma mark - GCExtendedGamepadSnapshotDataVersion2+
+    // Left and right thumbstick clickable values (0, 1)
+    BOOL leftThumbstickButton API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2));
+    BOOL rightThumbstickButton API_AVAILABLE(macos(10.14.4), ios(12.2), tvos(12.2));
+
+} GCExtendedGamepadSnapshotData;
+#pragma pack(pop)
+
+/**Fills out a snapshot from any compatible NSData source
+ 
+ @return NO if data is nil, snapshotData is nil or the contents of data does not contain a compatible snapshot. YES for all other cases.
+ */
+GAMECONTROLLER_EXPORT
+BOOL GCExtendedGamepadSnapshotDataFromNSData(GCExtendedGamepadSnapshotData *__nullable snapshotData, NSData *__nullable data);
 
-} GCExtendedGamepadSnapShotDataV100;
+/**Creates an NSData object from a snapshot.
+ If the version and size is not set in the snapshot the data will automatically have the version GCCurrentExtendedGamepadSnapshotDataVersion and sizeof(GCExtendedGamepadSnapshotData) set as the values implicitly.
+ 
+ @return nil if the snapshot is NULL, otherwise an NSData instance compatible with GCExtendedGamepadSnapshot.snapshotData
+ */
+GAMECONTROLLER_EXPORT
+NSData *__nullable NSDataFromGCExtendedGamepadSnapshotData(GCExtendedGamepadSnapshotData *__nullable snapshotData);
+
+
+#pragma mark - Deprecated Versioning System
+
+#pragma pack(push)
+typedef struct {
+    // Standard information
+    uint16_t version;   // 0x0100
+    uint16_t size;      //sizeof(GCExtendedGamepadSnapShotDataV100) or larger
+    
+    // Extended gamepad data
+    // Axes in the range [-1.0, 1.0]
+    float dpadX;
+    float dpadY;
+    
+    // Buttons in the range [0.0, 1.0]
+    float buttonA;
+    float buttonB;
+    float buttonX;
+    float buttonY;
+    float leftShoulder;
+    float rightShoulder;
+    
+    // Axes in the range [-1.0, 1.0]
+    float leftThumbstickX;
+    float leftThumbstickY;
+    float rightThumbstickX;
+    float rightThumbstickY;
+    
+    // Buttons in the range [0.0, 1.0]
+    float leftTrigger;
+    float rightTrigger;
+    
+} GCExtendedGamepadSnapShotDataV100 __attribute__((deprecated("GCExtendedGamepadSnapShotDataV100 has been deprecated, use GCExtendedGamepadSnapshotData instead")));
 #pragma pack(pop)
 
 /**Fills out a v100 snapshot from any compatible NSData source
@@ -66,7 +129,7 @@
  @return NO if data is nil, snapshotData is nil or the contents of data does not contain a compatible snapshot. YES for all other cases.
  */
 GAMECONTROLLER_EXPORT
-BOOL GCExtendedGamepadSnapShotDataV100FromNSData(GCExtendedGamepadSnapShotDataV100 *__nullable snapshotData, NSData *__nullable data);
+BOOL GCExtendedGamepadSnapShotDataV100FromNSData(GCExtendedGamepadSnapShotDataV100 *__nullable snapshotData, NSData *__nullable data) __attribute__((deprecated("GCExtendedGamepadSnapShotDataV100FromNSData has been deprecated, use GCExtendedGamepadSnapshotDataFromNSData instead")));
 
 /**Creates an NSData object from a v100 snapshot.
  If the version and size is not set in the snapshot the data will automatically have version 0x100 and sizeof(GCExtendedGamepadSnapShotDataV100) set as the values implicitly.
@@ -74,6 +137,5 @@
  @return nil if the snapshot is NULL, otherwise an NSData instance compatible with GCExtendedGamepadSnapshot.snapshotData
  */
 GAMECONTROLLER_EXPORT
-NSData *__nullable NSDataFromGCExtendedGamepadSnapShotDataV100(GCExtendedGamepadSnapShotDataV100 *__nullable snapshotData);
-
+NSData *__nullable NSDataFromGCExtendedGamepadSnapShotDataV100(GCExtendedGamepadSnapShotDataV100 *__nullable snapshotData) __attribute__((deprecated("NSDataFromGCExtendedGamepadSnapShotDataV100 has been deprecated, use NSDataFromGCExtendedGamepadSnapshotData instead")));
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepadSnapshot.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepadSnapshot.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepadSnapshot.h	2018-10-16 01:39:12.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepadSnapshot.h	2019-01-22 12:27:06.000000000 -0500
@@ -30,6 +30,50 @@
 
 @end
 
+typedef NS_ENUM(NSInteger, GCMicroGamepadSnapshotDataVersion) {
+    GCMicroGamepadSnapshotDataVersion1 = 0x0100
+};
+
+extern const GCMicroGamepadSnapshotDataVersion GCCurrentMicroGamepadSnapshotDataVersion;
+
+#pragma pack(push, 1)
+typedef struct {
+
+#pragma mark - GCMicroGamepadSnapshotDataVersion1+
+    uint16_t version;
+    uint16_t size;
+    
+    // Standard gamepad data
+    // Axes in the range [-1.0, 1.0]
+    float dpadX;
+    float dpadY;
+    
+    // Buttons in the range [0.0, 1.0]
+    float buttonA;
+    float buttonX;
+    
+} GCMicroGamepadSnapshotData;
+#pragma pack(pop)
+
+/**Fills out a snapshot from any compatible NSData source
+ 
+ @return NO if data is nil, snapshotData is nil or the contents of data does not contain a compatible snapshot. YES for all other cases.
+ */
+GAMECONTROLLER_EXPORT
+BOOL GCMicroGamepadSnapshotDataFromNSData(GCMicroGamepadSnapshotData *__nullable snapshotData, NSData *__nullable data);
+
+/**Creates an NSData object from a snapshot.
+ If the version and size is not set in the snapshot the data will automatically have version GCCurrentMicroGamepadSnapshotDataVersion and sizeof(GCMicroGamepadSnapshotData) set as the values implicitly.
+ 
+ @return nil if the snapshot is NULL, otherwise an NSData instance compatible with GCGamepadSnapshot.snapshotData
+ */
+GAMECONTROLLER_EXPORT
+NSData *__nullable NSDataFromGCMicroGamepadSnapshotData(GCMicroGamepadSnapshotData *__nullable snapshotData);
+
+
+
+#pragma mark - Deprecated Versioning System
+
 #pragma pack(push, 1)
 typedef struct {
     // Standard information
@@ -45,7 +89,7 @@
     float buttonA;
     float buttonX;
     
-} GCMicroGamepadSnapShotDataV100;
+} GCMicroGamepadSnapShotDataV100 __attribute__((deprecated("GCMicroGamepadSnapShotDataV100 has been deprecated, use GCMicroGamepadSnapshotData instead")));
 #pragma pack(pop)
 
 /**Fills out a v100 snapshot from any compatible NSData source
@@ -53,7 +97,7 @@
  @return NO if data is nil, snapshotData is nil or the contents of data does not contain a compatible snapshot. YES for all other cases.
  */
 GAMECONTROLLER_EXPORT
-BOOL GCMicroGamepadSnapShotDataV100FromNSData(GCMicroGamepadSnapShotDataV100 *__nullable snapshotData, NSData *__nullable data);
+BOOL GCMicroGamepadSnapShotDataV100FromNSData(GCMicroGamepadSnapShotDataV100 *__nullable snapshotData, NSData *__nullable data) __attribute__((deprecated("GCMicroGamepadSnapShotDataV100FromNSData has been deprecated, use GCMicroGamepadSnapshotDataFromNSData instead")));
 
 /**Creates an NSData object from a v100 snapshot.
  If the version and size is not set in the snapshot the data will automatically have version 0x100 and sizeof(GCMicroGamepadSnapShotDataV100) set as the values implicitly.
@@ -61,6 +105,6 @@
  @return nil if the snapshot is NULL, otherwise an NSData instance compatible with GCGamepadSnapshot.snapshotData
  */
 GAMECONTROLLER_EXPORT
-NSData *__nullable NSDataFromGCMicroGamepadSnapShotDataV100(GCMicroGamepadSnapShotDataV100 *__nullable snapshotData);
+NSData *__nullable NSDataFromGCMicroGamepadSnapShotDataV100(GCMicroGamepadSnapShotDataV100 *__nullable snapshotData) __attribute__((deprecated("NSDataFromGCMicroGamepadSnapShotDataV100 has been deprecated, use NSDataFromGCMicroGamepadSnapshotData instead")));
 
 NS_ASSUME_NONNULL_END

```
