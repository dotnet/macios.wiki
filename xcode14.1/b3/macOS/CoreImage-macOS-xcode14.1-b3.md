#CoreImage.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h	2022-09-09 10:37:29.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIImageProcessor.h	2022-09-22 09:19:01.000000000 -0500
@@ -106,7 +106,7 @@
 #endif
 
 // Override this class property to return false if you want your processor to be given
-// CIImageProcessorInput objects that have not been synchonized for CPU access.
+// CIImageProcessorInput objects that have not been synchronized for CPU access.
 //
 // Generally, if your subclass uses the GPU your should override this method to return false.
 // If not overridden, true is returned.
@@ -120,7 +120,7 @@
 
 // Call this method on your CIImageProcessorKernel subclass to create a new CIImage of the specified extent.
 // The inputs and arguments will be retained so that your subclass can be called when the image is drawn.
-// Arguments is a dictionary containing inmutable objects of type NSData, NSString, NSNumber,
+// Arguments is a dictionary containing immutable objects of type NSData, NSString, NSNumber,
 // CIVector or CIColor.
 //
 // This method will return [CIImage emptyImage] if extent is empty.
@@ -170,7 +170,7 @@
 // This texture must not be modified by the block.
 @property (nonatomic, readonly, nullable) id<MTLTexture> metalTexture;
 
-// A 64-bit digest that uniquely descibes the contents of the input to a processor.
+// A 64-bit digest that uniquely describes the contents of the input to a processor.
 // This digest will change if the graph of the input changes in any way.
 @property (nonatomic, readonly) uint64_t digest NS_AVAILABLE(13_0, 16_0);
 
@@ -208,7 +208,7 @@
 // Returns a MTLCommandBuffer that can be used for encoding commands (if rendering using Metal).
 @property (nonatomic, readonly, nullable) id<MTLCommandBuffer> metalCommandBuffer;
 
-// A 64-bit digest that uniquely descibes the contents of the output of a processor.
+// A 64-bit digest that uniquely describes the contents of the output of a processor.
 // This digest will change if the graph up to and including the output of the processor changes in any way.
 @property (nonatomic, readonly) uint64_t digest NS_AVAILABLE(13_0, 16_0);
 

```