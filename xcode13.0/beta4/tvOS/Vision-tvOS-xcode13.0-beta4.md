#Vision.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h /Applications/Xcode_13.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h
--- /Applications/Xcode_13.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2021-07-13 00:38:09.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Vision.framework/Headers/VNTypes.h	2021-07-22 14:33:37.000000000 -0400
@@ -30,6 +30,25 @@
 */
 typedef NSString *VNBarcodeSymbology NS_STRING_ENUM;
 
+// Deprecated symbols
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyAztec_SwiftDeprecated NS_SWIFT_NAME(Aztec) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyAztec", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39_SwiftDeprecated NS_SWIFT_NAME(Code39) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39Checksum_SwiftDeprecated NS_SWIFT_NAME(Code39Checksum) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39Checksum", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39FullASCII_SwiftDeprecated NS_SWIFT_NAME(Code39FullASCII) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39FullASCII", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39FullASCIIChecksum_SwiftDeprecated NS_SWIFT_NAME(Code39FullASCIIChecksum) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode39FullASCIIChecksum", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode93_SwiftDeprecated NS_SWIFT_NAME(Code93) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode93", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode93i_SwiftDeprecated NS_SWIFT_NAME(Code93i) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode93i", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode128_SwiftDeprecated NS_SWIFT_NAME(Code128) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyCode128", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyDataMatrix_SwiftDeprecated NS_SWIFT_NAME(DataMatrix) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyDataMatrix", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyEAN8_SwiftDeprecated NS_SWIFT_NAME(EAN8) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyEAN8", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyEAN13_SwiftDeprecated NS_SWIFT_NAME(EAN13) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyEAN13", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2of5_SwiftDeprecated NS_SWIFT_NAME(I2of5) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyI2of5", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyI2of5Checksum_SwiftDeprecated NS_SWIFT_NAME(I2of5Checksum) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyI2of5Checksum", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyITF14_SwiftDeprecated NS_SWIFT_NAME(ITF14) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyITF14", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyPDF417_SwiftDeprecated NS_SWIFT_NAME(PDF417) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyPDF417", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyQR_SwiftDeprecated NS_SWIFT_NAME(QR) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyQR", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyUPCE_SwiftDeprecated NS_SWIFT_NAME(UPCE) API_DEPRECATED_WITH_REPLACEMENT("VNBarcodeSymbologyUPCE", macos(10.13, 12.0), ios(11.0, 15.0), tvos(11.0, 15.0));
+
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyAztec NS_SWIFT_NAME(aztec) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39 NS_SWIFT_NAME(code39) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCode39Checksum NS_SWIFT_NAME(code39Checksum) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
@@ -48,12 +67,12 @@
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyQR NS_SWIFT_NAME(qr) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyUPCE NS_SWIFT_NAME(upce) API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 // Revision 2
-VN_EXPORT VNBarcodeSymbology  const VNBarcodeSymbologyCodabar NS_SWIFT_NAME(codabar) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
-VN_EXPORT VNBarcodeSymbology  const VNBarcodeSymbologyGS1DataBar NS_SWIFT_NAME(gs1DataBar) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
-VN_EXPORT VNBarcodeSymbology  const VNBarcodeSymbologyGS1DataBarExpanded NS_SWIFT_NAME(gs1DataBarExpanded) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
-VN_EXPORT VNBarcodeSymbology  const VNBarcodeSymbologyGS1DataBarLimited NS_SWIFT_NAME(gs1DataBarLimited) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
-VN_EXPORT VNBarcodeSymbology  const VNBarcodeSymbologyMicroPDF417 NS_SWIFT_NAME(microPDF417) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
-VN_EXPORT VNBarcodeSymbology  const VNBarcodeSymbologyMicroQR NS_SWIFT_NAME(microQR) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyCodabar NS_SWIFT_NAME(codabar) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyGS1DataBar NS_SWIFT_NAME(gs1DataBar) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyGS1DataBarExpanded NS_SWIFT_NAME(gs1DataBarExpanded) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyGS1DataBarLimited NS_SWIFT_NAME(gs1DataBarLimited) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyMicroPDF417 NS_SWIFT_NAME(microPDF417) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
+VN_EXPORT VNBarcodeSymbology const VNBarcodeSymbologyMicroQR NS_SWIFT_NAME(microQR) API_AVAILABLE(macos(12.0), ios(15.0), tvos(15.0));
 
 
 API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0))

```