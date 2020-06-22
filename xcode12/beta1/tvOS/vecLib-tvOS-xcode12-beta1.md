#vecLib.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h	2020-03-06 13:48:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h	2020-06-18 10:48:52.000000000 -0400
@@ -3,682 +3,1628 @@
 #ifndef __BNNS_HEADER__
 #define __BNNS_HEADER__
 
-#include <stddef.h>
-#include <stdint.h>
+#include "bnns_constants.h"
+#include "bnns_structures.h"
 
-// Availability
 #if __has_include( <Availability.h> )
 #include <Availability.h>
 #else
 #define __API_AVAILABLE(...)
+#define __API_DEPRECATED_WITH_REPLACEMENT(...)
 #endif
 
-#ifdef __cplusplus
-extern "C" {
-#endif
-
-// Nullability
 #if __has_feature(assume_nonnull)
-  _Pragma("clang assume_nonnull begin")
+_Pragma("clang assume_nonnull begin")
 #else
 #define _Null_unspecified
 #define _Nullable
 #define _Nonnull
 #endif
 
-/*
-
-  Logging
-
-  When a parameter is invalid or an internal error occurs, an error message will be logged.
-  Some combinations of parameters may not be supported. In that case, an info message will be logged.
-
-*/
-
-/*!
+#ifdef __cplusplus
+extern "C" {
+#endif
 
-@abstract Type for user-provided memory allocation function
+/*
 
-@discussion Should conform to posix_memalign(), and must be compatible with the memory deallocation function.
+ Logging
 
-@param memptr Pointer to a <tt>(void *)</tt> receiving the address of the allocated memory.
-@param alignment Requested alignment, must be a power of 2, and at least <tt>sizeof(void *)</tt>.
-@param size Number of bytes to allocate.
+ When a parameter is invalid or an internal error occurs, an error message will be logged.
+ Some combinations of parameters may not be supported. In that case, an info message will be logged.
 
-@return 0 on success, or an error value on failure.
+ */
 
-*/
-typedef int (*BNNSAlloc)(void * _Nullable * _Nullable memptr, size_t alignment, size_t size);
+#pragma mark - Filter creation
 
 /*!
 
-@abstract Type for user-provided memory deallocation function
-
-@discussion Should conform to free(), and must be compatible with the memory allocation function.
-
-@param ptr Address of the block to release.
+ @abstract Filter object
 
-*/
-typedef void (*BNNSFree)(void * _Null_unspecified ptr);
-
-#pragma mark - Constants
+ */
+typedef void * _Nullable BNNSFilter;
 
 /*!
- 
-@abstract Storage data type
-
-@constant BNNSDataTypeFloatBit
-Common bit to floating point types, this constant is not a valid type
-
-@constant BNNSDataTypeFloat16
-16-bit half precision floating point
-
-@constant BNNSDataTypeFloat32
-32-bit single precision floating point
-
-@constant BNNSDataTypeIntBit
-Common bit to signed integer types, this constant is not a valid type
-
-@constant BNNSDataTypeInt8
-8-bit signed integer
-
-@constant BNNSDataTypeInt16
-16-bit signed integer
-
-@constant BNNSDataTypeIn32
-32-bit signed integer
 
-@constant BNNSDataTypeUIntBit
-Common bit to unsigned integer types, this constant is not a valid type (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @abstract Create a convolution layer filter
 
-@constant BNNSDataTypeUInt8
-8-bit unsigned integer (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @discussion
+ Creates a filter applying the convolution described in <tt>layer_params</tt>.
+ Some combinations of the parameters may not be supported, in which case the call will fail.
 
-@constant BNNSDataTypeUInt16
-16-bit unsigned integer (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @param layer_params Layer parameters and input, weights, output, bias and activation descriptors
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-@constant BNNSDataTypeUIn32
-32-bit unsigned integer (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @return A new non-NULL filter on success, and NULL on failure.
 
-@constant BNNSDataTypeIndexedBit
-Common bit to indexed floating point types, this constant is not a valid type
-
-@constant BNNSDataTypeIndexed8
-8-bit unsigned indices into a floating point conversion table (256 values)
-
-*/
-typedef enum {
-
-  BNNSDataTypeFloatBit            = 0x10000,
-  BNNSDataTypeFloat16             = BNNSDataTypeFloatBit | 16,
-  BNNSDataTypeFloat32             = BNNSDataTypeFloatBit | 32,
-
-  BNNSDataTypeIntBit              = 0x20000,
-  BNNSDataTypeInt8                = BNNSDataTypeIntBit | 8,
-  BNNSDataTypeInt16               = BNNSDataTypeIntBit | 16,
-  BNNSDataTypeInt32               = BNNSDataTypeIntBit | 32,
-
-  // The UInt fields are available in macOS 10.13, iOS 11, tvOS 11, watchOS 4
-  BNNSDataTypeUIntBit             = 0x40000,
-  BNNSDataTypeUInt8               = BNNSDataTypeUIntBit | 8,
-  BNNSDataTypeUInt16              = BNNSDataTypeUIntBit | 16,
-  BNNSDataTypeUInt32              = BNNSDataTypeUIntBit | 32,
-
-  BNNSDataTypeIndexedBit          = 0x80000,
-  BNNSDataTypeIndexed8            = BNNSDataTypeIndexedBit | 8,
-
-} BNNSDataType;
+ */
+BNNSFilter BNNSFilterCreateLayerConvolution(const BNNSLayerParametersConvolution * layer_params,
+                                            const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
-@abstract Pooling layer function
+ @abstract Create a transposed convolution layer filter (also known as deconvolution)
 
-@discussion
-In the definitions below, the input sample is <tt>X<sub>i</sub></tt> and has <tt>N</tt> elements.
-
-@constant BNNSPoolingFunctionMax
-max(X<sub>i</sub>)
-
-@constant BNNSPoolingFunctionAverage
-&sum;<sub>i</sub> X<sub>i</sub> / N
-
-*/
-typedef enum {
+ @discussion
+ Creates a filter applying the transposed convolution described in <tt>layer_params</tt>.
+ Some combinations of the parameters may not be supported, in which case the call will fail.
+ Currently only BNNSDataTypeFloat32 data type is supported.
+ @param layer_params Layer parameters and input, weights, output, bias and activation descriptors
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-  BNNSPoolingFunctionMax          = 0,
-  BNNSPoolingFunctionAverage      = 1,
+ @return A new non-NULL filter on success, and NULL on failure.
 
-} BNNSPoolingFunction;
+ */
+BNNSFilter BNNSFilterCreateLayerTransposedConvolution(const BNNSLayerParametersConvolution * layer_params,
+                                                      const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
-@abstract Activation layer function
-
-@constant BNNSActivationFunctionIdentity
-x
-
-@constant BNNSActivationFunctionRectifiedLinear
-0 if x<0, and x if x>=0
-
-@constant BNNSActivationFunctionLeakyRectifiedLinear
-alpha*x if x<0, and x if x>=0
-
-@constant BNNSActivationFunctionSigmoid
-sigmoid(x)
-
-@constant BNNSActivationFunctionTanh
-tanh(x)
+ @abstract Create a fully connected layer filter
 
-@constant BNNSActivationFunctionScaledTanh
-alpha*tanh(x*beta)
+ @discussion
+ Creates a filter applying the fully connected layer described in <tt>layer_params</tt>.
+ Some combinations of the parameters may not be supported, in which case the call will fail.
 
-@constant BNNSActivationFunctionAbs
-abs(x) (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @param layer_params  input, weights, output, bias and activation descriptors
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-@constant BNNSActivationFunctionLinear
-alpha*x (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @return A new non-NULL filter on success, and NULL on failure.
 
-@constant BNNSActivationFunctionClamp
-min(max(x, alpha), beta) (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
-
-@constant BNNSActivationFunctionIntegerLinearSaturate
-Saturate<output_type>((iscale * x + ioffset) >> ishift)
-This is an arithmetic shift, preserving sign. (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
-
-@constant BNNSActivationFunctionIntegerLinearSaturatePerChannel
-Saturate<output_type>((iscale_per_channel[channel] * x + ioffset_per_channel[channel]) >> ishift_per_channel[channel]) for each channel
-This is an arithmetic shift, preserving sign. (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
-
-@constant BNNSActivationFunctionSoftmax
-softmax(x)_i = exp(x_i) / ( sum_i exp(x_i) )
-(macOS 10.13, iOS 11, tvOS 11, watchOS 4)
- 
-*/
-typedef enum {
-
-  BNNSActivationFunctionIdentity                        =  0,
-  BNNSActivationFunctionRectifiedLinear                 =  1,
-  BNNSActivationFunctionLeakyRectifiedLinear            =  2,
-  BNNSActivationFunctionSigmoid                         =  3,
-  BNNSActivationFunctionTanh                            =  4,
-  BNNSActivationFunctionScaledTanh                      =  5,
-  BNNSActivationFunctionAbs                             =  6,
-
-  // The following fields are available in macOS 10.13, iOS 11, tvOS 11, watchOS 4
-
-  BNNSActivationFunctionLinear                          =  7,
-  BNNSActivationFunctionClamp                           =  8,
-  BNNSActivationFunctionIntegerLinearSaturate           =  9,
-  BNNSActivationFunctionIntegerLinearSaturatePerChannel = 10,
-  BNNSActivationFunctionSoftmax                         = 11,
-
-} BNNSActivationFunction;
+ */
+BNNSFilter BNNSFilterCreateLayerFullyConnected(const BNNSLayerParametersFullyConnected * layer_params,
+                                               const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
-@abstract Filter creation flags
+ @abstract Create a pooling layer filter
 
-@constant BNNSFlagsUseClientPtr
+ @discussion
+ Creates a filter applying the pooling layer described in <tt>layer_params</tt>
+ Some combinations of the parameters may not be supported, in which case the call will fail.
 
-Instructs the filter to keep the pointers provided by the client at creation time (weights, bias), and work directly from this data. In that
-case, the client must ensure these pointers remain valid through the entire lifetime of the filter.
+ @param layer_params Layer parameters and input, weights, output, bias and activation descriptors
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-If not set, the filter creation function must allocate buffers, and keep an internal copy of the data. In that case, the client doesn't have
-to keep the pointers valid after the filter is created.
+ @return A new non-NULL filter on success, and NULL on failure.
 
-*/
-typedef enum {
-
-  BNNSFlagsUseClientPtr                         = 0x0001,
-
-} BNNSFlags;
-
-#pragma mark - Data formats
+ */
+BNNSFilter BNNSFilterCreateLayerPooling(const BNNSLayerParametersPooling * layer_params,
+                                        const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
-@abstract Image stack descriptor
+ @abstract Create a Activation/Conversion layer filter
 
-@discussion
-An image stack is a sequence of images with the same width and height. Each image in the sequence is called a channel.
-For example, a RGB image will be stored as three separate channels. A pixel has only one scalar value, stored using the type
-described by <tt>data_type</tt>.
-
-Pixel <tt>P(c,x,y)</tt> at position <tt>(x,y)</tt> in channel <tt>c</tt> is stored in
-<tt>data[x + row_stride * y + image_stride * c]</tt>, with
-<tt>x=0..width-1</tt>,
-<tt>y=0..height-1</tt>,
-<tt>c=0..channels-1</tt>. <tt>row_stride &geq; width</tt>, <tt>image_stride &geq; row_stride * height</tt>.
-
-Int<n> types are converted to floating point using float Y = DATA_SCALE * (float)X + DATA_BIAS, and back to integer using Int<n> X = convert_and_saturate(Y / DATA_SCALE - DATA_BIAS)
-
-@field width Image width
-@field height Image height
-@field channels Number of images in stack
-@field row_stride Increment (in values) between image rows
-@field image_stride Increment (in values) between image channels
-@field data_type Storage data type for image values. INDEXED data types are not allowed here.
-@field data_scale Conversion scale for image values, used for INT,UINT data types only
-@field data_bias Conversion bias for image values, used for INT,UINT data types only
+ @discussion
+ Creates a filter applying the given activation function or conversions.
+ Input and output must have the same number of elements.
 
-*/
-typedef struct {
+ @param layer_params  input, output and activation descriptors
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-  size_t width;
-  size_t height;
-  size_t channels;
-  size_t row_stride;
-  size_t image_stride;
-  
-  BNNSDataType data_type;
-  float        data_scale;
-  float        data_bias;
+ @return A new non-NULL filter on success, and NULL on failure.
 
-} BNNSImageStackDescriptor;
+ */
+BNNSFilter BNNSFilterCreateLayerActivation(const BNNSLayerParametersActivation * layer_params,
+                                           const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
-@abstract Vector format descriptor
-
-@discussion
-Represents a vector of dimension <tt>size</tt>.
-Each vector element is a scalar value, stored using the type specified in <tt>data_type</tt>.
-
-Component <tt>V(i)</tt> at index <tt>i</tt> is stored in <tt>data[i]</tt>, with <tt>i=0..size-1</tt>.
-
-Int<n> types are converted to floating point using float Y = DATA_SCALE * (float)X + DATA_BIAS, and back to integer using Int<n> X = convert_and_saturate(Y / DATA_SCALE - DATA_BIAS)
+ @abstract Create a Loss layer filter
 
-@field size Vector dimension
-@field data_type Storage data type for vector values. INDEXED data types are not allowed here.
-@field data_scale Conversion scale for vector values, used for INT,UINT data types only
-@field data_bias Conversion bias for vector values, used for INT,UINT data types only
+ @discussion
+ Creates a filter applying loss function and loss reduction.
 
-*/
-typedef struct {
+ @param layer_params  input, output and loss description
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-  size_t size;
-  
-  BNNSDataType data_type;
-  float        data_scale;
-  float        data_bias;
+ @return A new non-NULL filter on success, and NULL on failure.
 
-} BNNSVectorDescriptor;
-
-#pragma mark - Layer parameters
+ */
+BNNSFilter BNNSFilterCreateLayerLoss(const void * _Nonnull layer_params,
+                                     const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
-@abstract Common layer parameters
+ @abstract Create a Normalization layer filter
 
-@discussion Int<n> types are converted to floating point using float Y = DATA_SCALE * (float)X + DATA_BIAS, and back to integer using Int<n> X = convert_and_saturate(Y / DATA_SCALE - DATA_BIAS)
+ @discussion
+ Creates a normalization filter that normalize inputs based on mean, variance and trainable parameters beta and gamma.
 
-@field data Pointer to layer values (weights, bias), layout and size are specific to each layer
-@field data_type Storage data type for the values stored in <tt>data</tt>
-@field data_scale Conversion scale for values, used for INT data types only, ignored for INDEXED and FLOAT data types
-@field data_bias Conversion bias for values, used for INT data types only, ignored for INDEXED and FLOAT data types
-@field data_table Conversion table (256 values) for indexed floating point data, used for INDEXED data types only
+ @param normType type of normalization, currently supporting batch, instance, layer and group norm.
+ @param layer_params  normalization layer parameters pointer.
+ @param filter_params Filter runtime parameters, may be NULL for default parameters.
 
-*/
-typedef struct {
+ @return A new non-NULL filter on success, and NULL on failure.
 
-  const void * _Nullable  data;
-  BNNSDataType            data_type;
-  float                   data_scale;
-  float                   data_bias;
-  const float * _Nullable data_table;
-
-} BNNSLayerData;
+ */
+BNNSFilter BNNSFilterCreateLayerNormalization(BNNSFilterType normType,
+                                              const BNNSLayerParametersNormalization * layer_params,
+                                              const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
-@abstract Common activation function parameters
+ @abstract Create an Arithmetic layer filter
 
-@field function Activation function
-@field alpha Parameter to the activation function
-@field beta Parameter to the activation function
+ @discussion
+ Creates an Arithmetic filter such as add, subtract, multiply.
 
-@field iscale Scale for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
-@field ioffset Offset for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
-@field ishift Shift for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @param layer_params  Arithmetic layer parameters pointer.
+ @param filter_params Filter runtime parameters, may be NULL for default parameters.
 
-@field iscale_per_channel Scale per channel for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
-@field ioffset_per_channel Offset per channel for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
-@field ishift_per_channel Shift per channel for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @return A new non-NULL filter on success, and NULL on failure.
 
-*/
-typedef struct {
+ */
+BNNSFilter BNNSFilterCreateLayerArithmetic(const BNNSLayerParametersArithmetic * layer_params,
+                                           const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
-  BNNSActivationFunction function;
-  float alpha;
-  float beta;
+/*!
 
-  // The following fields are available in macOS 10.13, iOS 11, tvOS 11, watchOS 4
+ @abstract Create a Permute layer filter
 
-  int32_t iscale;
-  int32_t ioffset;
-  int32_t ishift;
+ @discussion
+ Creates a permute layer filter that copies one tensor to another whilst permuting the order of the axes
 
-  const int32_t * _Nullable iscale_per_channel;
-  const int32_t * _Nullable ioffset_per_channel;
-  const int32_t * _Nullable ishift_per_channel;
+ @param layer_params  Permute layer parameters pointer.
+ @param filter_params Filter runtime parameters, may be NULL for default parameters.
 
-} BNNSActivation;
+ @return A new non-NULL filter on success, and NULL on failure.
 
-/*!
-
-@abstract Convolution parameters
+ */
+BNNSFilter BNNSFilterCreateLayerPermute(const BNNSLayerParametersPermute * layer_params,
+                                        const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
-@discussion
-The convolution product Output = Weights &times; Input is defined as follows.  Pixel <tt>Output(o,x,y)</tt> of the output image stack receives:
-<br><tt>Output(o,x,y) = &sum;<sub>i,kx,ky</sub> Weight(o,i,kx,ky) * Input(i,x_stride * x + kx,y_stride * y + ky)</tt> with
-<tt>kx=0..k_width-1</tt>, <tt>ky=0..k_height-1</tt>,
-<tt>i=0..in_channels-1</tt>, <tt>o=0..out_channels-1</tt>,
-<tt>x=0..out_width-1</tt>, <tt>y=0..out_height-1</tt>.
-
-After the convolution is applied, the output is updated with bias and/or activation function as follows:
-<br><tt>Output(o,x,y) = ActivationFunction( Bias(o) + Output(o,x,y) )</tt>.
-
-Dimensions must satisfy:
-<br><tt>in_width + 2 * x_padding = x_stride * ( out_width - 1 ) + k_width</tt>, and <tt>in_height + 2 * y_padding = y_stride * ( out_height - 1 ) + k_height</tt>.
-<br>A common use case is <tt>x_stride=y_stride=1</tt>, and <tt>x_padding=y_padding=0</tt>. In that case, <tt>in_width = out_width + k_width - 1</tt>, and <tt>in_height = out_height + k_height - 1</tt>.
-
-Padding is a border of 0 values virtually added to the input image.
-
-Coefficient <tt>Weight(o,i,kx,ky)</tt> for output image <tt>o=0..out_channels-1</tt>, input image <tt>i=0..in_channels-1</tt>, and kernel point (kx,ky) is
-stored in <tt>weights[kx + k_width * (ky + k_height * (i + in_channels * o))]</tt>, where
-the convolution kernel dimensions are <tt>k_width,k_height</tt>.
-
-@field x_stride X increment in the input image
-@field y_stride Y increment in the input image
-@field x_padding X padding, virtual 0 values added to the left and right of each channel of the input stack
-@field y_padding Y padding, virtual 0 values added to the top and bottom of each channel of the input stack
-@field k_width Width of the convolution kernel
-@field k_height Height of the convolution kernel
-@field in_channels Number of input channels
-@field out_channels Number of output channels
-
-@field weights Convolution weights, <tt>k_width * k_height * in_channels * out_channels</tt> values, with the layout described in the discussion
-@field bias Layer bias, <tt>out_channels</tt> values, one for each output channel
-@field activation Layer activation function
+/*
+ @abstract Create a dropout filter
 
-*/
-typedef struct {
+ @discussion
+ The function will:
+     validate correctness of the parameters
+     create a new dropout filter
+
+ @param layer_params dropout layer parameters
+ @param filter_params filter parameters
+ @return A new non-NULL filter on success, and NULL on failure.
 
-  size_t x_stride;
-  size_t y_stride;
-  size_t x_padding;
-  size_t y_padding;
-  size_t k_width;
-  size_t k_height;
-  size_t in_channels;
-  size_t out_channels;
-
-  BNNSLayerData weights;
-  BNNSLayerData bias;
-  BNNSActivation activation;
-  
-} BNNSConvolutionLayerParameters;
+ */
+BNNSFilter BNNSFilterCreateLayerDropout(const BNNSLayerParametersDropout * layer_params,
+                                        const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
-
-@abstract Fully connected layer parameters
+ @abstract Create a padding filter
 
 @discussion
-The output of a fully connected layer is the result of a matrix-vector product.
-The output vector is defined by <tt>Output(o) = &sum;<sub>i</sub> Weight(o,i) * Input(i)</tt> for <tt>i=0..in_size-1</tt>, <tt>o=0..out_size-1</tt>.
-
-Coefficient <tt>Weight(o,i)</tt> is stored in <tt>weights[i + o * in_size]</tt>.
-
-After the matrix product, the output is updated with bias and/or activation function as follows:
-<br><tt>Output(o) = ActivationFunction( Bias(o) + Output(o) )</tt>.
-
-@field in_size Size of input vector
-@field out_size Size of output vector
+The function will:
+   validate correctness of the filter parameters
+   create a new padding filter
 
-@field weights Matrix coefficients, <tt>in_size * out_size</tt> values, with the layout described in the discussion
-@field bias Layer bias, <tt>out_size</tt> values, one for each output component
-@field activation Layer activation function
+@param layer_params padding layer parameters
+@param filter_params filter parameters
+@return A new non-NULL filter on success, and NULL on failure.
 
 */
-typedef struct {
 
-  size_t in_size;
-  size_t out_size;
+BNNSFilter _Nullable BNNSFilterCreateLayerPadding(const BNNSLayerParametersPadding * layer_params,
+                                        const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
 
-  BNNSLayerData weights;
-  BNNSLayerData bias;
-  BNNSActivation activation;
-  
-} BNNSFullyConnectedLayerParameters;
+/*! @abstract Create a layer representing a broadcast matrix multiplication
+ *
+ *  @discussion See BNNSLayerParametersBroadcastMatMul for a full description of this layer.
+ *
+ *  @seealso BNNSLayerParametersBroadcastMatMul
+ *
+ *  @param layer_params layer description
+ *  @param filter_params Filter runtime parameters, may be NULL for default parameters
+ *  @return A new non-NULL filter on success, and NULL on failure.
+ */
+BNNSFilter BNNSFilterCreateLayerBroadcastMatMul(const BNNSLayerParametersBroadcastMatMul *layer_params,
+                                                const BNNSFilterParameters  * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*! @abstract Creates a layer representing an arbitrary tensor contraction
+ *
+ *  @discussion
+ *  For a full discussion of this layer, see BNNSLayerParametersTensorContraction.
+ *
+ *  @seealso BNNSLayerParametersTensorContraction
+ *
+ *  @param layer_params layer description
+ *  @param filter_params Filter runtime parameters, may be NULL for default parameters
+ *  @return A new non-NULL filter on success, and NULL on failure.
+ */
+BNNSFilter BNNSFilterCreateLayerTensorContraction(const BNNSLayerParametersTensorContraction *layer_params,
+                                                  const BNNSFilterParameters  * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*! @abstract Create a layer representing a Gram matrix calculation
+ *
+ *  @discussion
+ *  Performs the Gram matrix calculation:
+ *    y[ f, c ] = alpha * sum_{i,j} x[ i, j, f ] * x[ i, j, c ]
+ *
+ *  @seealso BNNSLayerParametersGram
+ *
+ *  @param layer_params layer description
+ *  @param filter_params Filter runtime parameters, may be NULL for default parameters
+ *  @return A new non-NULL filter on success, and NULL on failure.
+ */
+BNNSFilter BNNSFilterCreateLayerGram(const BNNSLayerParametersGram *layer_params,
+                                     const BNNSFilterParameters  * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*! @abstract Create a layer representing a resizing in one or more dimensions
+ *
+ *  @discussion See BNNSLayerParametersResize for a full description of this layer.
+ *
+ *  @seealso BNNSLayerParametersResize
+ *
+ *  @param layer_params layer description
+ *  @param filter_params Filter runtime parameters, may be NULL for default parameters
+ *  @return A new non-NULL filter on success, and NULL on failure.
+*/
+BNNSFilter BNNSFilterCreateLayerResize(const BNNSLayerParametersResize *layer_params,
+                                       const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*! @abstract Create a multiheaded attention layer
+ *
+ *  @discussion See BNNSLayerParametersMultiheadAttention for a full description of this layer.
+ *
+ *  @seealso BNNSLayerParametersMultiheadAttention
+ *
+ *  @param layer_params layer description
+ *  @param filter_params Filter runtime parameters, may be NULL for default parameters
+ *  @return A new non-NULL filter on success, and NULL on failure.
+ */
+BNNSFilter BNNSFilterCreateLayerMultiheadAttention(const BNNSLayerParametersMultiheadAttention * layer_params,
+                                                   const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*! @abstract Create a reduction layer
+ *
+ *  @discussion See BNNSLayerParametersReduction for a full description of this layer.
+ *
+ *  @seealso BNNSLayerParametersReduction
+ *
+ *  @param layer_params layer description
+ *  @param filter_params Filter runtime parameters, may be NULL for default parameters
+ *  @return A new non-NULL filter on success, and NULL on failure.
+ */
+BNNSFilter BNNSFilterCreateLayerReduction(const BNNSLayerParametersReduction * layer_params,
+                                          const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+  @abstract Create a fused filter
+
+  @discussion
+  Create an N layer fused filter that process input in the following way: input -> filter0 -> filter1 -> ... -> filter N-1 -> output
+  first N-1 filters must have activation function BNNSActivationFunctionIdentity
+  last filter may have a different activation function. gradient computation restrictions on last activation function are the same as in BNNSFilterApplyBackwardBatch.
+
+  For K between 0 and N-2, the K filter output descriptor and the K+1 filter input descriptor  must have the same sizes, strides and data type.
+
+  Initial implementation support fusing 2 filters in the following configurations:
+  Configuration 1: Convolution -> Batchnorm+Activation
+  filter0 is convolution and filter1 is batchnorm, the filter_type and layer_params arrays should be as follows:
+  filter_type: [BNNSConvolution, BNNSBatchNorm]
+  layer_params: [pointer to BNNSLayerParametersConvolution, pointer to BNNSLayerParametersBatchNorm]
+  convolution must have activation function BNNSActivationFunctionIdentity, batchnorm can have any activation function as long as it comply with fused activation restrictions described in BNNSFilterApplyBackwardBatch
+
+  Configuration 2: FullyConnected -> Batchnorm+Activation
+  filter0 is fully connected and filter1 is batchnorm, the filter_type and layer_params arrays should be as follows:
+  filter_type: [BNNSFullyConnected, BNNSBatchNorm]
+  layer_params: [pointer to BNNSLayerParametersFullyConnected, pointer to BNNSLayerParametersBatchNorm]
+  fully connected must have activation function BNNSActivationFunctionIdentity, batchnorm can have any activation function as long as it comply with fused activation restrictions described in BNNSFilterApplyBackwardBatch
+
+  @param number_of_fused_filters number of filters to fuse
+  @param filter_type pointer to an array of filter type, array size must be number_of_fused_filters
+  @param layer_params pointer to an array of layer parameter pointers. layer_params array size must be number_of_fused_filters
+  every layer parameter structure must be valid and match the type specified in filter_type array, such that layer parameter at index i of layer_params can be used to create a stand-alone filter of the type specified by the filter type in filter_type array at index i.
+  @param filter_params Filter runtime parameters, may be NULL for default parameters.
+
+  @return A new non-NULL filter on success, and NULL on failure.
+
+ */
+BNNSFilter BNNSFilterCreateFusedLayer(const size_t number_of_fused_filters,
+                                      const BNNSFilterType * filter_type,
+                                      const void *_Nonnull *_Nonnull layer_params,
+                                      const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+#pragma mark - Inference
+
+/*!
+  @abstract Apply a filter
+
+  @param filter Filter to apply
+  @param in Pointer to the input data
+  @param out Pointer to the output data
+
+  @return 0 on success, and -1 on failure.
+ */
+int BNNSFilterApply(BNNSFilter filter, const void * in, void * out)
+__API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 
 /*!
 
-@abstract Pooling layer parameters
-
-@discussion
-The pooling is defined as follows.  Pixel <tt>Output(o,x,y)</tt> of the output image stack receives:
-<br><tt>Output(o,x,y) = PoolingFunction( Input(o,x_stride * x + kx,y_stride * y + ky) )</tt> with <tt>kx=0..k_width-1</tt>, <tt>ky=0..k_height-1</tt>,
-<tt>o=0..out_channels-1</tt>, <tt>x=0..out_width-1</tt>, <tt>y=0..out_height-1</tt>.
-
-After the pooling is applied, the output is updated with bias and/or activation function as follows:
-<br><tt>Output(o,x,y) = ActivationFunction( Bias(o) + Output(o,x,y) )</tt>.
-
-Dimensions must satisfy:
-<br><tt>in_width + 2 * x_padding >= x_stride * (out_width - 1) + 1</tt>,
-<br><tt>iin_height + 2 * y_padding >= p->y_stride * (o->height - 1) + 1</tt>.
-
-Padding is a border of 0 values virtually added to the input image.
-
-@field x_stride X increment in the input image
-@field y_stride Y increment in the input image
-@field x_padding X padding, virtual 0 values added to the left and right of each channel of the input stack
-@field y_padding Y padding, virtual 0 values added to the top and bottom of each channel of the input stack
-@field k_width Width of the pooling kernel
-@field k_height Height of the pooling kernel
-@field in_channels Number of input channels
-@field out_channels Number of output channels
-
-@field pooling_function Selects the pooling function to apply to each sample
-@field bias Layer bias, <tt>out_channels</tt> values
-@field activation Layer activation function
-
-*/
-typedef struct {
-
-  size_t x_stride;
-  size_t y_stride;
-  size_t x_padding;
-  size_t y_padding;
-  size_t k_width;
-  size_t k_height;
-  size_t in_channels;
-  size_t out_channels;
-  
-  BNNSPoolingFunction pooling_function;
-  BNNSLayerData bias;
-  BNNSActivation activation;
-
-} BNNSPoolingLayerParameters;
+  @abstract Apply a filter to several pairs of (input, output) data
 
-#pragma mark - Filter parameters
+  @discussion
+  The filter is applied for each of the <tt>batch_size</tt> inputs, and produces <tt>batch_size</tt> outputs.
+  <tt>in</tt> (resp. <tt>out</tt>) is expected to point to <tt>batch_size</tt> times the input (resp. output) object size defined when the filter was created.
+
+  @param filter Filter to apply
+  @param batch_size Number of (input, output) pairs to process
+  @param in Pointer to the input data
+  @param in_stride Increment (in values) between inputs
+  @param out Pointer to the output data
+  @param out_stride Increment (in values) between outputs
+
+  @return 0 on success, and -1 on failure.
+
+ */
+
+int BNNSFilterApplyBatch(BNNSFilter filter,
+                         size_t batch_size,
+                         const void * in,
+                         size_t in_stride,
+                         void * out,
+                         size_t out_stride)
+__API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 
 /*!
+ @abstract Applies a previously created pooling layer filter
 
-@abstract Common filter parameters
+ @discussion
+ Pooling layer filter is applied for each of the batch_size inputs, and produces batch_size outputs. indices is optional.
+ in (resp. out) is expected to point to batch_size times the input (resp. output) object size defined when the filter was created.
+ indices has the same size as output if not null.
+
+ @param filter Filter to apply
+ @param batch_size Number of (input, output, indices)  to process
+ @param in Pointer to the input data
+ @param in_stride Increment (in values) between inputs
+ @param out  Pointer to the output data
+ @param out_stride Increment (in values) between outputs
+ @param indices  Pointer to the indices data generated by max pooling.
+ - max pooling produces indices if not null. indices must have the same dimension and stride as the output data.
+ - max unpooling requires a valid pointer. indices must have the same dimension and stride as the input data.
+ - ignored for other pooling functions
+ @param idx_stride Increment (in values) between indices
+ */
+int BNNSPoolingFilterApplyBatch(BNNSFilter filter, size_t batch_size,
+                                const void * _Nonnull in, size_t in_stride,
+                                void * _Nonnull out, size_t out_stride,
+                                size_t * _Nullable indices, size_t idx_stride)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+  @abstract Apply a filter
+
+  @param filter Filter to apply
+  @param inA Pointer to the first input tensor
+  @param inB Pointer to the second input tensor
+  @param out Pointer to the output data
+
+  @return 0 on success, and -1 on failure.
+*/
+int BNNSFilterApplyTwoInput(BNNSFilter filter,
+                            const void * inA,
+                            const void * inB,
+                            void * out)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+  @abstract Apply a filter to a several pairs of (input, output) data
+
+  @discussion
+  The filter is applied for each of the <tt>batch_size</tt> inputs, and produces <tt>batch_size</tt> outputs.
+  <tt>in</tt> (resp. <tt>out</tt>) is expected to point to <tt>batch_size</tt> times the input (resp. output) object size defined when the filter was created.
+
+  @param filter Filter to apply
+  @param batch_size Number of (input, output) pairs to process
+  @param inA Pointer to the first input tensor
+  @param inA_stride Increment (in values) between inputs in the first tensor
+  @param inB Pointer to the second input tensor
+  @param inB_stride Increment (in values) between inputs in the second tensor
+  @param out Pointer to the output data
+  @param out_stride Increment (in values) between outputs
+
+  @return 0 on success, and -1 on failure.
+
+*/
+int BNNSFilterApplyTwoInputBatch(BNNSFilter filter,
+                                 size_t batch_size,
+                                 const void * inA,
+                                 size_t inA_stride,
+                                 const void * inB,
+                                 size_t inB_stride,
+                                 void * out,
+                                 size_t out_stride)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply a normalization filter to several pairs of (input, output) data
+
+ @discussion
+ The filter is applied for each of the <tt>batch_size</tt> inputs, and produces <tt>batch_size</tt> outputs.
+ <tt>in</tt> (resp. <tt>out</tt>) is expected to point to <tt>batch_size</tt> times the input (resp. output) object size defined when the filter was created.
+
+ Normalization filter supports two different modes - training and inference.
+ In training mode, only current batch/instance/layer/group statistics are used to normalize the input.
+ In addition, training mode may store information internally to be used during backward computation.
+ For batch norm and instance norm, moving mean and moving variance are computed during training
+ so they can be later used during inference, ignored if null.
+ For layer norm and group norm, moving mean and moving variance are not supported and ignored.
+
+ For batch norm and instance norm,  moving mean and moving variance are used to normalize the input during inference if not null.
+ Otherwise, current batch/instance/layer/group statistics are used to normalize the input.
+
+ output address equal to input address (in-place) is supported for both training and inference
+
+ @param filter Filter to apply
+ @param batch_size Number of (input, output) pairs to process
+ @param in Pointer to the input data
+ @param in_stride Increment (in values) between inputs
+ @param out Pointer to the output data
+ @param out_stride Increment (in values) between outputs
+ @param training true if training, false if inference
+
+ @return 0 on success, and -1 on failure.
+
+ */
+
+int BNNSNormalizationFilterApplyBatch(BNNSFilter filter,
+                                      size_t batch_size,
+                                      const void * in,
+                                      size_t in_stride,
+                                      void * out,
+                                      size_t out_stride,
+                                      bool training)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply a fused filter to several pairs of (input, output) data
+
+ @discussion
+ The filter is applied for each of the <tt>batch_size</tt> inputs, and produces <tt>batch_size</tt> outputs.
+ <tt>in</tt> (resp. <tt>out</tt>) is expected to point to <tt>batch_size</tt> times the input (resp. output) object size defined when the filter was created.
+
+ @param filter Filter to apply
+ @param batch_size Number of (input, output) pairs to process
+ @param in Pointer to the input data
+ @param in_stride Increment (in values) between inputs
+ @param out  Pointer to the output data
+ @param out_stride Increment (in values) between outputs
+ @param training true if training, false if inference
+ -ignored if none of the filters is batchnorm
+ -see training flag information in BNNSBatchNormFilterApplyBatch
+
+ @return 0 on success, and -1 on failure.
+
+ */
+
+int BNNSFusedFilterApplyBatch(BNNSFilter filter,
+                              size_t batch_size,
+                              const void * in,
+                              size_t in_stride,
+                              void * out,
+                              size_t out_stride,
+                              bool training)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply an arithmetic filter to several pairs of (input set, output) data
+
+ @discussion
+ an input set is composed of the inputs necessary to compute a given arithmetic operation.
+
+ The filter is applied for each of the <tt>batch_size</tt> inputs, and produces <tt>batch_size</tt> outputs.
+ <tt>batch_size</tt> is ignored for an input or output if its type is BNNSConstant or BNNSParameter.
+
+ <tt>in</tt> is expected to point to an array of arithmetic operation inputs as required by the given arithmetic operation.
+ Inputs and output must have the same data layout. Input support broadcasting such that two descriptors are compatible if for every dimension descriptors sizes are equal or one of them is 1.
+ for example, a valid addition operation could have input1 size [1,3,4], input2 size [2,3,1] and output size [2,3,4]
+ unless specified otherwise, each input size should be equal to output size or be broadcast compatible.
+ inputs are allowed to point to a common address (same input), in which case gradients in backward compute must also point to a common address (same gradient).
+
+ for example, an addition arithmetic operation require two inputs, and therefore the in array size and the in_stride array size is 2.
+ each pointer in the in array should point to a valid input.
+ in case input1, input2 and output types are all BNNSSample, the output for each output sample in the batch will be the addition of the corresponding batch sample in input1 and in input2.
+ if output and input1 are BNNSSample and input2 is BNNSConstant or BNNSParameter, the output for each output sample in the batch will be the addition of the corresponding batch sample in input1 and input2 where batch is ignored for input2.
+
+ Some arithmetic functions support in-place processing for forward and backward apply operations. That is the input and output (or output_delta and input_delta) may use the same pointer and descriptor in order to save memory (if the layer has multiple inputs, the user may choose which to use in-place).
+ The input data is destroyed in the process, thus care must be taken during the forward pass to ensure all required inputs to the backward pass are preserved (noting that this layer’s input is normally the preceding layer’s output).
+ In addition, descriptors for input being processed in-place and output must exactly match. in-place descriptor types must also match in case batch size > 1.
+
+ @param filter Filter to apply
+ @param batch_size Number of (input sets, output) pairs to process
+ @param number_of_inputs number of inputs for the arithmetic operation
+ @param in pointer to an array of input pointers. in array size must be number_of_inputs.
+ @param in_stride pointer to an array of input strides, each stride is an Increment (in values) between inputs in the batch for a corresponding input in the in array.
+ @param out Pointer to the output data
+ @param out_stride Increment (in values) between outputs
+
+ @return 0 on success, and -1 on failure.
+
+ */
+int BNNSArithmeticFilterApplyBatch(BNNSFilter filter,
+                                   size_t batch_size,
+                                   size_t number_of_inputs,
+                                   const void *_Nonnull *_Nonnull in,
+                                   const size_t * in_stride,
+                                   void * out,
+                                   size_t out_stride)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+
+/*! @abstract Applies a previously created multihead attention layer
+ *
+ *  @discussion
+ *  When training, the backward pass can be accelerated by caching intermediate values from the forward pass.
+ *  This is done by providing a memory buffer backprop_cache. The recommended size for this buffer may be obtained by calling
+ *  the function with the pointer backprop_cache_size set to non-NULL, and backprop_cache set to NULL. The recommended size
+ *  will be stored in *backprop_cache_size (the layer application will not be perfomed).
+ *  The user may optionally provide a scratch workspace. The required size will depend the size of backprop_cache provided, and
+ *  if no scratch workspace is provided one will be allocated internally. The size of required workspace can be obtained by calling
+ *  the routine with a non-NULL workspace_size parameter and a NULL workspace pointer, and the required size will be returned
+ *  in *workspace_size (the layer application will not be perfomed).
+ *  If both backprop_cache_size and workspace_size are queried simulateneously, the returned workspace size will assume that
+ *  the full backprop_cache_size is provided.
+ *
+ *  @param F Filter to apply created by a previous call to BNNSFilterCreateLayerMultiheadAttention()
+ *  @param batch_size Number of inputs in batch
+ *  @param query Pointer to data for query input matrix, layout as described by layer_params->query.target_desc
+ *  @param query_stride Batch stride for query
+ *  @param key Pointer to data for key input matrix, layout as described by layer_params->key.target_desc
+ *  @param key_stride Batch stride for key
+ *  @param key_mask Mask applied to key for ignoring entries. A 1D tensor of type BNNSDataTypeBoolean and shape
+ *         source_length. Where this tensor evalautes to true, the corresponding elements of the key matrix are
+ *         ignored in the attention operation. No key mask is applied if NULL is passed.
+ *  @param key_mask_stride Batch stride for key_mask
+ *  @param value Pointer to data for value input matrix, layout as described by layer_params->value.target_desc
+ *  @param value_stride Batch stride for value
+ *  @param output Pointer to data for output matrix, layout as described by layer_params->output.target_desc
+ *  @param output_stride Batch stride for output
+ *  @param add_to_attention Optional, a 2D tensor of shape target_length x source_length that is used as part of the mask function prior
+ *         to softmax in the attention calculation (the matrix X in the layer description). No matrix is added if this pointer is NULL.
+ *  @param backprop_cache_size Specifies the size of the array backprop_cache, in bytes.
+ *         If backprop_cache_size is not-NULL but backprop_cache is NULL, the recommended size for backprop_cache_size
+ *         will be set, but not other calculations will be performed (except to set workspace_size if requested).
+ *  @param backprop_cache Is used to store intermediate results that can be used to accelerate a future call to
+ *         BNNSApplyMultiheadAttentionBackward.
+ *  @param workspace_size Specifies the size of the array workspace, in bytes.
+ *         If workspace_size is not-NULL but workspace is NULL, the recommended size for workspace_size
+ *         will be set, but not other calculations will be performed (except to set backprop_cache_size if requested).
+ *  @param workspace Is used as a scratch buffer during the calculation.
+ */
+int BNNSApplyMultiheadAttention(BNNSFilter F, size_t batch_size,
+                                void const* query, size_t query_stride,
+                                void const* key, size_t key_stride,
+                                BNNSNDArrayDescriptor const* _Nullable key_mask, size_t key_mask_stride,
+                                void const* value, size_t value_stride,
+                                void *output, size_t output_stride,
+                                BNNSNDArrayDescriptor const* _Nullable add_to_attention,
+                                size_t * _Nullable backprop_cache_size, void * _Nullable backprop_cache,
+                                size_t * _Nullable workspace_size, void * _Nullable workspace)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+#pragma mark - Filter destruction
 
-@field flags
-A logical OR of zero or more values from BNNSFlags.
+/*!
 
-@field n_threads
-If 0, use the best number of threads for the current machine.
-Otherwise, specifies the number of worker threads to execute.
+  @abstract Destroy filter
 
-@field alloc_memory
-If not NULL, will be called to allocate memory. Otherwise, posix_memalign() will be called.
-Must be compatible with the free_memory function.
+  @discussion Releases all resources allocated for this filter.
 
-@field free_memory
-If not NULL, will be called to deallocate memory. Otherwise, free() will be called.
-Must be compatible with the alloc_memory function.
+  @param filter Filter to destroy
 
 */
-typedef struct {
-
-  uint32_t flags;
-  size_t n_threads;
-  BNNSAlloc _Nullable alloc_memory;
-  BNNSFree _Nullable free_memory;
 
-} BNNSFilterParameters;
-
-#pragma mark - Filter creation
-
-/*!
-
-@abstract Filter object
+void BNNSFilterDestroy(BNNSFilter filter)
+__API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 
-*/
-typedef void * _Nullable BNNSFilter;
+#pragma mark - Training
 
 /*!
 
-@abstract Create a convolution layer filter
+  @abstract Apply a single step of optimization to one or more parameters
 
-@discussion
-Creates a filter applying the convolution described in <tt>layer_params</tt>.
-Some combinations of the parameters may not be supported, in which case the call will fail.
+  @discussion
+  The optimizer will use the specified optimization algorithm to update a set of parameters such as weights and bias.
+  Data layout in memory of parameters, gradients and accumulators arrays must be contiguous, such that stride[0]=1 and for every N>0 stride[N]=stride[N-1]*size[N-1]. strides   in the descriptors may be provided as zeros.
+  accumulators must be allocated by caller and have the same size as a matching parameter. accumulator descriptor data must be set to zero the first time the filter is   applied.
+  OptimizerAlgFields pointer is saved internally, changes to the struct fields such as learning_rate for BNNSOptimizerSGDMomentumFields structure are allowed between   filter apply calls.
+
+  Accumulator requirements depend on the optimzation algorithm and its parameters:
+
+  BNNSOptimzerFunctionSGDMomentum
+  ===============================
+  Set to NULL for vanilla SGD (indicating momentum is 0).
+  Set to a size number_of_parameters array if use of momentum is desired.
+
+  BNNSOptimizerFunctionAdam
+  =======================
+  Set to a size 2*number_of_parameters array.
+  The first number_of_parameters pointers are used for the first momentum descriptors, and the subsequent number_of_parameters pointers are used for the second  momentum descriptors.
+
+  BNNSOptimizerFunctionRMSProp
+  ==========================
+  Should be of size k*number_of_parameters, where
+    k = 1  +  (OptimizerAlgFields.centered ? 1 : 0)  + (OptimizerAlgFields.momentum != 0.0).
+  That is to say a base of one accumulator per parameter, with one extra accumulator required for each of centering and momentum if they are enabled.
+  Using the notation used in the description of BNNSOptimizerRMSPropFields, the first number_of_parameters pointers are used for n_i, the next
+  set are used for g_i (iff centering is used) and the next set are used for the momentum Δ_i (iff momentum γ != 0.0).
+
+  @param function Optimization function (algorithm) to use
+  @param OptimizerAlgFields Parameters for optimization function, pointer to a struct whose type is determined by the value of function.
+  @param number_of_parameters number of parameters to update
+  @param parameters array of parameter descriptors
+  @param gradients array of gradient descriptors. Each gradient descriptor data in the array must be the same size as its matching parameter descriptor in the  parameters array.
+  @param accumulators array of accumulator descriptors. Required number of accumulators varies depending on optimization algorithm and parameters - see function description. In all cases, accumulators must be allocated and initialized to zero by the user prior to the first call optimization step.
+  @param filter_params Filter runtime parameters, may be NULL for default parameters.
+
+  @returns 0 on success, non-zero on failure
+*/
+int BNNSOptimizerStep(BNNSOptimizerFunction function, const void *OptimizerAlgFields,
+                      size_t number_of_parameters,
+                      BNNSNDArrayDescriptor *_Nonnull *_Nonnull parameters,
+                      const BNNSNDArrayDescriptor *_Nonnull *_Nonnull gradients,
+                      BNNSNDArrayDescriptor * _Nullable * _Nullable accumulators,
+                      const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply filter backward to generate input delta, weights delta and bias delta
+
+ @discussion
+ For a general filter f that computes output y by using weights w and bias b
+ The forward pass filter computation can be described as:
+ y = f(x,w,b)
+ for example, the output y of a convolution filter f can be described as
+ y = f(x,w,b) = w*x+b
+
+ The backward computation uses the output delta (dy) to generate the input delta (dx), weight delta (dw) and bias delta (db)
+ In some cases the backward computation function also requires the forward pass input (x) and the forward pass output (y).
+
+ The following arguments are required for the backward computation:
+ out_delta descriptor (dy) are the gradients arriving from the following filter and must be provided.
+ in pointer is the forward pass input (x) and should be provided if not specified it is ignored
+ out pointer is the forward pass output (y) and should be provided if not specified it is ignored
+
+ For dropout processing, it only needs delta of input/output, and the result is independent of forward input/output.  So backward apply will ignore input/output.
+
+ The following gradients are generated by the backward computation.
+ in_delta  - the input delta (dx)
+ weights_delta - the weight delta (dw)
+ bias_delta - the bias delta (db)
+ NULL descriptor pointers will not be computed. data field of a valid descriptor must point to the delta buffer to be produced.
+
+ Important activation information:
+ For any general activation function, when computing activation layer backward, the forward pass input (x) to the activation is required.
+ However, in most activation functions, it is possible and faster to compute the activation backward from the forward pass output y.
+ In the case of fused computation and activation layers, it is mandatory to provide the forward pass output y.
+ Notice that some activation functions cannot be fused with the computation filters.
+
+ Activation backward functions that can accept either forward pass input or forward pass output (output is prefered):
+ BNNSActivationFunctionIdentity
+ BNNSActivationFunctionRectifiedLinear
+ BNNSActivationFunctionLeakyRectifiedLinear   (if alpha > 0.0 and weights_delta is not present)
+ BNNSActivationFunctionSigmoid
+ BNNSActivationFunctionLogSigmoid
+ BNNSActivationFunctionTanh
+ BNNSActivationFunctionLinear
+ BNNSActivationFunctionClamp
+ BNNSActivationFunctionSoftmax
+ BNNSActivationFunctionHardSigmoid
+ BNNSActivationFunctionSoftplus
+ BNNSActivationFunctionSoftsign
+ BNNSActivationFunctionELU
+ BNNSActivationFunctionSELU
+ BNNSActivationFunctionCELU
+ BNNSActivationFunctionClampedLeakyRectifiedLinear  (if alpha > 0.0)
+ BNNSActivationFunctionLinearWithBias
+ BNNSActivationFunctionLogSoftmax
+ BNNSActivationFunctionHardShrink
+ BNNSActivationFunctionSoftShrink
+ BNNSActivationFunctionTanhShrink
+ BNNSActivationFunctionThreshold
+
+ The activation functions above can be fused with computation in training, only if the forward pass output y is provided in backward apply.
+
+ Other activation functions require forward pass input and does not support fusing computation with activation, such as:
+ BNNSActivationFunctionAbs
+ BNNSActivationFunctionGELUApproximation
+ BNNSActivationFunctionGELUApproximation2
+
+ Additional requirements:
+ BNNSFlagsUseClientPtr flag must be enabled when creating the filter.
+ data_type of all descriptors must be BNNSDataTypeFloat32.
+
+ @param filter Filter to apply backward
+ @param batch_size Number of (input, output) pairs to process
+ @param in Pointer to the forward pass input data (x)
+ - ignored when computing input delta and bias delta unless filter is pooling or filter is activation and backpropagation from output is supported.
+ @param in_stride Increment (in values) between inputs
+ - ignored when computing input delta or bias delta if the filter is not pooling
+ @param in_delta Pointer to the input delta descriptor
+ - not produced if null
+ @param in_delta_stride Increment (in values) between input deltas
+ @param out Pointer to the forward pass output data (y)
+ - out is ignored in all filters if activation is BNNSActivationFunctionIdentity
+ - some activation function backward computation can run faster if provided with the forward output
+ - fused computation and activation filters such as convolution with activation must provide the forward pass output
+ @param out_stride Increment (in values) between outputs
+ @param out_delta Pointer to the output delta descriptor (dy)
+ @param out_delta_stride Increment (in values) between output deltas
+ @param weights_delta Pointer to the weights delta descriptor
+ - delta is aggregated across batch
+ - not produced if null
+ - computed weights_delta layout will match the filter weight layout that was provided at the creation of the filter
+ @param bias_delta Pointer to the bias delta descriptor
+ - not produced if null
+ @return 0 on success, and -1 on failure.
+ */
+int BNNSFilterApplyBackwardBatch(BNNSFilter filter,
+                                 size_t batch_size,
+                                 const void * _Nullable in,
+                                 size_t in_stride,
+                                 BNNSNDArrayDescriptor * _Nullable in_delta,
+                                 size_t in_delta_stride,
+                                 const void * _Nullable out,
+                                 size_t out_stride,
+                                 const BNNSNDArrayDescriptor * out_delta,
+                                 size_t out_delta_stride,
+                                 BNNSNDArrayDescriptor * _Nullable weights_delta,
+                                 BNNSNDArrayDescriptor * _Nullable bias_delta)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply pooling filter backward to generate input delta and bias delta
+
+ @discussion
+ This is similar to BNNSFilterApplyBackwardBatch, but takes indices as an optional input.
+ It is mandatory to compute all active gradients in a single function call. computation of input delta is not required in case the filter is the first layer in the network
+
+ @param filter Filter to apply backward
+ @param batch_size Number of (input, output, indices) to process
+ @param in Pointer to the forward pass input data (x)
+ @param in_stride Increment (in values) between inputs
+ @param in_delta Pointer to the input delta descriptor
+ - not produced if null
+ @param in_delta_stride Increment (in values) between input deltas
+ @param out Pointer to the forward pass output data (y)
+ - out is ignored if activation is BNNSActivationFunctionIdentity
+ - fused pooling and activation filters  must provide the forward pass output
+ @param out_stride Increment (in values) between outputs
+ @param out_delta Pointer to the output delta descriptor (dy)
+ @param out_delta_stride Increment (in values) between output deltas
+ @param bias_delta Pointer to the bias delta descriptor
+ - not produced if null
+ @param indices Pointer to the forward pass indices data generated by max pooling.
+ - max pooling could use indices to reduce computation if not null. indices must have the same dimension and stride as the output data.
+ - max unpooling requires a valid pointer. indices must have the same dimension and stride as the input data.
+ - ignored for other pooling functions
+ @param idx_stride Increment (in values) between indices
+ @return 0 on success, and -1 on failure.
+ */
+int BNNSPoolingFilterApplyBackwardBatch(BNNSFilter filter,
+                                        size_t batch_size,
+                                        const void * _Nullable in,
+                                        size_t in_stride,
+                                        BNNSNDArrayDescriptor * _Nullable in_delta,
+                                        size_t in_delta_stride,
+                                        const void * _Nullable out,
+                                        size_t out_stride,
+                                        BNNSNDArrayDescriptor * _Nonnull out_delta,
+                                        size_t out_delta_stride,
+                                        BNNSNDArrayDescriptor * _Nullable bias_delta,
+                                        const size_t * _Nullable indices,
+                                        size_t idx_stride)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply filter backward to generate input deltas, weights delta and bias delta (two input version)
+
+ @discussion
+ For a general filter f that computes output y by using weights w and bias b
+ The forward pass filter computation can be described as:
+ y = f(x,w,b)
+ for example, the output y of a convolution filter f can be described as
+ y = f(x,w,b) = w*x+b
+
+ The backward computation uses the output delta (dy) to generate the input deltas (dxA, dxB), weight delta (dw) and bias delta (db) [as applicable]
+ In some cases the backward computation function also requires the forward pass input (x) and the forward pass output (y).
+
+ The following arguments are required for the backward computation:
+ out_delta descriptor (dy) are the gradients arriving from the following filter and must be provided.
+ in pointer is the forward pass input (x) and should be provided if not specified it is ignored
+ out pointer is the forward pass output (y) and should be provided if not specified it is ignored
+
+ The following gradients are generated by the backward computation.
+ in_delta  - the input delta (dx)
+ weights_delta - the weight delta (dw)
+ bias_delta - the bias delta (db)
+ NULL descriptor pointers will not be computed. data field of a valid descriptor must point to the delta buffer to be produced.
+
+ Important activation information:
+ For any general activation function, when computing activation layer backward, the forward pass input (x) to the activation is required.
+ However, in most activation functions, it is possible and faster to compute the activation backward from the forward pass output y.
+ In the case of fused computation and activation layers, it is mandatory to provide the forward pass output y.
+ Notice that some activation functions cannot be fused with the computation filters.
+
+ Activation backward functions that can accept either forward pass input or forward pass output (output is prefered):
+ BNNSActivationFunctionIdentity
+ BNNSActivationFunctionRectifiedLinear
+ BNNSActivationFunctionLeakyRectifiedLinear (if alpha >= 0.0)
+ BNNSActivationFunctionSigmoid
+ BNNSActivationFunctionLogSigmoid
+ BNNSActivationFunctionTanh
+ BNNSActivationFunctionLinear
+ BNNSActivationFunctionClamp
+ BNNSActivationFunctionSoftmax
+ BNNSActivationFunctionHardSigmoid
+ BNNSActivationFunctionSoftplus
+ BNNSActivationFunctionSoftsign
+ BNNSActivationFunctionELU
+ BNNSActivationFunctionSELU
+ BNNSActivationFunctionCELU
+ BNNSActivationFunctionClampedLeakyRectifiedLinear (if alpha >= 0.0)
+ BNNSActivationFunctionLinearWithBias
+ BNNSActivationFunctionLogSoftmax
+ BNNSActivationFunctionHardShrink
+ BNNSActivationFunctionSoftShrink
+ BNNSActivationFunctionTanhShrink
+ BNNSActivationFunctionThreshold
+
+ The activation functions above can be fused with computation in training, only if the forward pass output y is provided in backward apply.
+
+ Other activation functions require forward pass input and does not support fusing computation with activation, such as:
+ BNNSActivationFunctionAbs
+ BNNSActivationFunctionGELUApproximation
+ BNNSActivationFunctionGELUApproximation2
+
+ Additional requirements:
+ BNNSFlagsUseClientPtr flag must be enabled when creating the filter.
+ data_type of all descriptors must be BNNSDataTypeFloat32.
+
+ @param filter Filter to apply backward
+ @param batch_size Number of (input, output) pairs to process
+ @param inA Pointer to the forward pass input data (x)
+ @param inA_stride Increment (in values) between inputs
+ @param inA_delta Pointer to the input delta descriptor
+ - not produced if null
+ @param inA_delta_stride Increment (in values) between input deltas
+ @param inB Pointer to the forward pass input data (x)
+ @param inB_stride Increment (in values) between inputs
+ @param inB_delta Pointer to the input delta descriptor
+ - not produced if null
+ @param inB_delta_stride Increment (in values) between input deltas
+ @param out Pointer to the forward pass output data (y)
+ @param out_stride Increment (in values) between outputs
+ @param out_delta Pointer to the output delta descriptor (dy)
+ @param out_delta_stride Increment (in values) between output deltas
+ @param weights_delta Pointer to the weights delta descriptor
+ - delta is aggregated across batch
+ - not produced if null
+ - computed weights_delta layout will match the filter weight layout that was provided at the creation of the filter
+ @param bias_delta Pointer to the bias delta descriptor
+ - not produced if null
+ @return 0 on success, and -1 on failure.
+*/
+int BNNSFilterApplyBackwardTwoInputBatch(BNNSFilter filter,
+                                         size_t batch_size,
+                                         const void * _Nullable inA,
+                                         size_t inA_stride,
+                                         BNNSNDArrayDescriptor * _Nullable inA_delta,
+                                         size_t inA_delta_stride,
+                                         const void * _Nullable inB,
+                                         size_t inB_stride,
+                                         BNNSNDArrayDescriptor * _Nullable inB_delta,
+                                         size_t inB_delta_stride,
+                                         const void * _Nullable out,
+                                         size_t out_stride,
+                                         const BNNSNDArrayDescriptor * out_delta,
+                                         size_t out_delta_stride,
+                                         BNNSNDArrayDescriptor * _Nullable weights_delta,
+                                         BNNSNDArrayDescriptor * _Nullable bias_delta)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply a normalization filter backward to generate input delta, beta delta and gamma delta
+
+ @discussion
+ similar to BNNSFilterApplyBackwardBatch, but computing input delta, beta delta and gamma delta
+ It is mandatory to compute all active gradients in a single function call. computation of input delta is not required in case the filter is the first layer in the network
+
+ @param filter Filter to apply backward
+ @param batch_size Number of (input, output) pairs to process
+ @param in_delta Pointer to the input delta descriptor
+ - not produced if null
+ @param in_delta_stride Increment (in values) between input deltas
+ @param out Pointer to the forward pass output data (y)
+ - out is ignored if activation is BNNSActivationFunctionIdentity
+ - forward pass output must be provided in case of fused instance normalization and activation
+ @param out_stride Increment (in values) between outputs
+ @param out_delta Pointer to the output delta descriptor (dy)
+ - out delta may be modified in order to save memory allocations when computing fused activation backward
+ @param out_delta_stride Increment (in values) between output deltas
+ @param beta_delta Pointer to the beta delta descriptor
+ - not produced if null
+ @param gamma_delta Pointer to the gamma delta descriptor
+ - not produced if null
+ @return 0 on success, and -1 on failure.
+ */
+int BNNSNormalizationFilterApplyBackwardBatch(BNNSFilter filter,
+                                              size_t batch_size,
+                                              BNNSNDArrayDescriptor * _Nullable in_delta,
+                                              size_t in_delta_stride,
+                                              const void * _Nullable out,
+                                              size_t out_stride,
+                                              BNNSNDArrayDescriptor * out_delta,
+                                              size_t out_delta_stride,
+                                              BNNSNDArrayDescriptor * _Nullable beta_delta,
+                                              BNNSNDArrayDescriptor * _Nullable gamma_delta)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+  @abstract Apply a fused filter backward to generate gradients.
+
+  @discussion
+  similar to BNNSFilterApplyBackwardBatch, but computing gradients of an N layer fused filter.
+  It is mandatory to compute all active parameter delta in a single function call. computation of input delta is not required in case the fused filter is the first layer in the network
+
+  @param filter Filter to apply backward
+  @param batch_size Number of (input, output) pairs to process
+  @param in Pointer to the forward pass computation input data (x)
+  @param in_stride Increment (in values) between inputs
+  - ignored when computing input delta or bias delta if the filter is not pooling
+  @param in_delta Pointer to the computation input delta descriptor
+  - not produced if null
+  @param in_delta_stride Increment (in values) between input deltas
+  @param out Pointer to the forward pass output data (y)
+  - out is ignored if last filter activation is BNNSActivationFunctionIdentity
+  @param out_stride Increment (in values) between outputs
+  @param out_delta Pointer to the last filter output delta descriptor (dy)
+  - out delta may be modified to save memory when computing fused activation backward
+  @param out_delta_stride Increment (in values) between output deltas
+  @param delta_parameters
+  a pointer to an array of parameter delta pointers
+  order of parameter must be first filter parameters followed by second filter parameters until reaching the last filter parameters
+  for each filter parameters, the parameter order must follow the same order as in the stand-alone filter backward apply api
+  all filter parameters must be provided, excluding input delta and output delta which are provided separately
+  null pointer must be used for each non active parameter
+  for example, if first filter is convolution and second filter is batchnorm, parameters could be extracted in the following way:
+  BNNSNDArrayDescriptor* weights_delta = delta_parameters[0]; //weight delta is the first convolution parameter in BNNSFilterApplyBackwardBatch
+  BNNSNDArrayDescriptor* bias_delta = delta_parameters[1];  //bias delta is the second convolution parameter in BNNSFilterApplyBackwardBatch
+  BNNSNDArrayDescriptor* beta_delta = delta_parameters[2]; //first batchnorm parameter in BNNSBatchNormFilterApplyBackwardBatch
+  BNNSNDArrayDescriptor* gamma_delta = delta_parameters[3]; //second batchnorm parameter in BNNSBatchNormFilterApplyBackwardBatch
+
+  @return 0 on success, and -1 on failure.
+ */
+int BNNSFusedFilterApplyBackwardBatch(BNNSFilter filter,
+                                      size_t batch_size,
+                                      const void * _Nullable in,
+                                      size_t in_stride,
+                                      BNNSNDArrayDescriptor * _Nullable in_delta,
+                                      size_t in_delta_stride,
+                                      const void * _Nullable out,
+                                      size_t out_stride,
+                                      BNNSNDArrayDescriptor * out_delta,
+                                      size_t out_delta_stride,
+                                      BNNSNDArrayDescriptor * _Nullable * _Nullable delta_parameters)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply an arithmetic filter backward to generate input gradients
+
+ @discussion
+ Compute gradients for all arithmetic operation inputs
+ It is mandatory to compute all input gradients in a single function call.
+ if inputs were pointing to a common address during forward computation (same input), gradients should also point to a common address (same gradient)
+ descriptors for output delta and input delta that are being processed in-place must exactly match. in-place descriptor types must also match in case batch size > 1.
+
+ @param filter Filter to apply
+ @param batch_size Number of (input sets, output) pairs to process
+ @param number_of_inputs number of inputs for the arithmetic operation
+ @param in pointer to an array of input pointers. in array size must be number_of_inputs.
+ - in may be NULL for arithmetic layers that support forward in-place processing
+ @param in_stride pointer to an array of input strides, each stride is an Increment (in values) between inputs in the batch for a corresponding input in the in array.
+ @param in_delta pointer to an array of input delta pointers. in array size must be number_of_inputs.
+ @param in_delta_stride pointer to an array of input delta strides, each stride is an Increment (in values) between inputs deltas in the batch for a corresponding input in the in_delta array.
+ @param out Pointer to the forward pass output data (y)
+ - forward pass output must be provided in case of fused arithmetic and activation
+ - out may not be provided when activation is BNNSActivationFunctionIdentity, but in some arithmetic functions, providing the forward output may speedup the backward compute.
+ @param out_stride Increment (in values) between outputs
+ @param out_delta Pointer to the output delta descriptor (dy)
+ @param out_delta_stride Increment (in values) between output deltas
+
+ @return 0 on success, and -1 on failure.
+
+ */
+int BNNSArithmeticFilterApplyBackwardBatch(BNNSFilter filter,
+                                           size_t batch_size,
+                                           size_t number_of_inputs,
+                                           const void * _Nullable * _Nullable in,
+                                           const size_t * _Nullable in_stride,
+                                           BNNSNDArrayDescriptor *_Nonnull *_Nonnull in_delta,
+                                           const size_t * in_delta_stride,
+                                           const void * _Nullable out,
+                                           const size_t out_stride,
+                                           BNNSNDArrayDescriptor * out_delta,
+                                           const size_t out_delta_stride)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply permute filter backward to generate input gradient
+
+ @discussion
+ similar to BNNSFilterApplyBackwardBatch with only the necessary argument subset for permute.
+
+ @param filter Filter to apply
+ @param batch_size Number of (input, output) pairs to process
+ @param in_delta Pointer to the input delta descriptor
+ @param in_delta_stride Increment (in values) between input deltas
+ @param out_delta Pointer to the output delta descriptor
+ @param out_delta_stride Increment (in values) between output deltas
+
+ */
+int BNNSPermuteFilterApplyBackwardBatch(BNNSFilter filter,
+                                        size_t batch_size,
+                                        BNNSNDArrayDescriptor * in_delta,
+                                        size_t in_delta_stride,
+                                        const BNNSNDArrayDescriptor * out_delta,
+                                        size_t out_delta_stride)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply a loss filter to compute forward loss and loss gradient on a batch with several pairs of (input, labels)
+
+ @discussion
+ The filter is applied for each of the <tt>batch_size</tt> inputs,labels and computes reduced loss and an optional loss gradient.
+ <tt>in</tt> (resp. <tt>out</tt>) is expected to point to <tt>batch_size</tt> times the input (resp. output) object size defined when the filter was created.
+ The function supports forward loss computation, and also backward loss without back propagation from output delta.
+ Input delta computation is an optimization that can be used if the loss layer is the last layer in the network.
+
+ @param filter Loss filter to apply
+ @param batch_size Number of (input, labels) pairs to compute
+ @param in Pointer to the input data
+ @param in_stride Increment (in values) between inputs
+ @param labels Pointer to the labels
+ @param labels_stride Increment (in values) between labels
+ @param weights optional loss computation weight
+ @param weights_size weight size must be one of:
+ for softmax cross entropy:
+    0 results in no weight loss scaling.
+    1 results in same weight scaling for all samples in the batch.
+    batch_size results in different weight per each sample in the batch
+ for sigmoid cross enrtopy, mse and huber loss, weights_size must be one of:
+    0 results in no weight loss scaling.
+    1 results in same weight scaling for all samples in the batch.
+    batch_size*input_width results in different weight per each sample in the batch
+ @param out Pointer to the computed loss. output size depand on loss function and reduction function.
+ Loss array expected to be consecutive in memory (in case loss is unreduced), such that the stride between loss of consecutive samples in the batch is 1.
+ if loss is reduced, out will be a single result.
+ for softmax cross entropy, if loss is unreduced, out should be large enough to contain batch_size consecutive loss results.
+ for sigmoid cross entropy unreduced loss, mse unreduced loss and huber unreduced loss, out should be large enough to contain batch_size*input_width consecutive loss results, where input_width is size[0] of the input descriptor.
+
+ @param in_delta Pointer to the input delta descriptor
+ - not produced if null
+ @param in_delta_stride Increment (in values) between input deltas
+
+ @return 0 on success, and -1 on failure.
+
+ */
+int BNNSLossFilterApplyBatch(BNNSFilter filter,
+                             size_t batch_size,
+                             const void * in,
+                             size_t in_stride,
+                             const void * labels,
+                             size_t labels_stride,
+                             const void * _Nullable weights,
+                             size_t weights_size,
+                             void * out,
+                             BNNSNDArrayDescriptor * _Nullable in_delta,
+                             size_t in_delta_stride)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Apply a loss filter backward to generate gradients.
+
+ @discussion
+ The filter is applied for each of the <tt>batch_size</tt> inputs,labels and computes the backward loss gradient.
+ <tt>in</tt> (resp. <tt>out</tt>) is expected to point to <tt>batch_size</tt> times the input (resp. output) object size defined when the filter was created.
+ Note that if the loss layer is the last layer in the network, the BNNSLossFilterApplyBatch can be used to compute both forward and backward without back propagation from output delta.
+
+ @param filter Loss filter to apply
+ @param batch_size Number of (input, labels) pairs to compute
+ @param in Pointer to the input data
+ @param in_stride Increment (in values) between inputs
+ @param in_delta Pointer to the input delta descriptor
+ @param in_delta_stride Increment (in values) between input deltas
+ @param labels Pointer to the labels
+ @param labels_stride Increment (in values) between labels
+ @param weights optional loss computation weight
+ @param weights_size weight size must be one of:
+ for softmax cross entropy:
+    0 results in no weight loss scaling.
+    1 results in same weight scaling for all samples in the batch.
+    batch_size results in different weight per each sample in the batch
+ for sigmoid cross enrtopy, mse and huber loss, weights_size must be one of:
+    0 results in no weight loss scaling.
+    1 results in same weight scaling for all samples in the batch.
+    batch_size*input_width results in different weight per each sample in the batch
+ @param out_delta Pointer to the output delta descriptor
+ @param out_delta_stride Increment (in values) between output deltas
+
+ @return 0 on success, and -1 on failure.
+*/
+int BNNSLossFilterApplyBackwardBatch(BNNSFilter filter,
+                                     size_t batch_size,
+                                     const void * in,
+                                     size_t in_stride,
+                                     BNNSNDArrayDescriptor * in_delta,
+                                     size_t in_delta_stride,
+                                     const void * labels,
+                                     size_t labels_stride,
+                                     const void * _Nullable weights,
+                                     size_t weights_size,
+                                     const BNNSNDArrayDescriptor * out_delta,
+                                     size_t out_delta_stride)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*! @abstract Applies a previously created multihead attention layer backwards to obtain gradients
+ *
+ *  @discussion
+ *  Two common cases are that query=key=value or query=key. In these cases the backpropogated gradient for these parameters
+ *  the gradient calculation is then the sum of the individual deltas. If any the pointers query_param_delta.target_desc.data,
+ *  key_param_delta.target_desc.data or value_param_delta.target_desc.data are equal to each other, the returned tensor will
+ *  be set correctly to the sum of the components.
+ *
+ *  @param F Filter to apply created by a previous call to BNNSFilterCreateLayerMultiheadAttention()
+ *  @param batch_size Number of inputs in batch
+ *  @param query Pointer to data for query input matrix, layout as described by layer_params->query.target_desc
+ *  @param query_stride Batch stride for query
+ *  @param query_param_delta Pointer to data structure used to hold deltas for corresponding components. A NULL value
+ *         in a member's data component indicates that it should not be computed.
+ *         The value query_param_delta.target_desc.stride[2] is used as the batch stride for query_param_delta.target_desc.
+ *  @param key Pointer to data for key input matrix, layout as described by layer_params->key.target_desc
+ *  @param key_stride Batch stride for key
+ *  @param key_mask Mask applied to key for ignoring entries, layout as described in forward call.
+ *         No mask is applied if this pointer is NULL.
+ *  @param key_mask_stride Batch stride for key_mask
+ *  @param key_param_delta Pointer to data structure used to hold deltas for corresponding components. A NULL value
+ *         in a member's data component indicates that it should not be computed.
+ *         The value key_param_delta.target_desc.stride[2] is used as the batch stride for key_param_delta.target_desc.
+ *  @param value Pointer to data for value input matrix, layout as described by layer_params->value.target_desc
+ *  @param value_stride Batch stride for value
+ *  @param value_param_delta Pointer to data structure used to hold deltas for corresponding components. A NULL value
+ *         in a member's data component indicates that it should not be computed.
+ *         The value value_param_delta.target_desc.stride[2] is used as the batch stride for value_param_delta.target_desc.
+ *  @param add_to_attention Optional, a 2D tensor of shape target_length x source_length that is used as part of the mask function prior
+ *         to softmax in the attention calculation (the matrix X in the layer description). No matrix is added if this pointer is NULL.
+ *  @param output Pointer to data for output matrix, , layout as described by layer_params->output.target_desc
+ *  @param output_stride Batch stride for output.
+ *  @param output_param_delta Pointer to data structure used to hold deltas for corresponding components. A NULL value
+ *         in a member's data component indicates that it should not be computed.
+ *         The value output_param_delta.target_desc.stride[2] is used as the batch stride for output_param_delta.target_desc.
+ *  @param backprop_cache_size Specifies the size of the array backprop_cache, in bytes. If 0, or backprop_cache is NULL,
+ *         backprop_cache is not accessed.
+ *  @param backprop_cache Is used to store intermediate results that can be used to accelerate a future call to
+ *         BNNSApplyMultiheadAttentionBackward.
+ *  @param workspace_size Specifies the size of the array workspace, in bytes.
+ *         If workspace_size is not-NULL but workspace is NULL, the recommended size for workspace_size
+ *         will be set, but not other calculations will be performed (except to set backprop_cache_size if requested).
+ *  @param workspace Is used as a scratch buffer during the calculation.
+ */
+int BNNSApplyMultiheadAttentionBackward(BNNSFilter F, size_t batch_size,
+                                        void const * _Nullable query, size_t query_stride,
+                                        BNNSMHAProjectionParameters * _Nullable query_param_delta,
+                                        void const * _Nullable key, size_t key_stride,
+                                        BNNSNDArrayDescriptor const* _Nullable key_mask, size_t key_mask_stride,
+                                        BNNSMHAProjectionParameters * _Nullable key_param_delta,
+                                        void const * _Nullable value, size_t value_stride,
+                                        BNNSMHAProjectionParameters * _Nullable value_param_delta,
+                                        BNNSNDArrayDescriptor const* _Nullable add_to_attention,
+                                        BNNSNDArrayDescriptor * _Nullable key_attn_bias_delta,
+                                        BNNSNDArrayDescriptor * _Nullable value_attn_bias_delta,
+                                        void const * _Nullable output, size_t output_stride,
+                                        BNNSMHAProjectionParameters * output_param_delta,
+                                        size_t backprop_cache_size, void * _Nullable backprop_cache,
+                                        size_t * _Nullable workspace_size, void * _Nullable workspace
+                                        )
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+#pragma mark - Direct inference
+
+/*!
+ @abstract return the minimum bytes capacity of the training cache buffer (used to store intermediate results during the forward pass)
+ @return minimum bytes capacity of the training cache buffer
+ */
+size_t BNNSComputeLSTMTrainingCacheCapacity(const BNNSLayerParametersLSTM * layer_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+ @abstract Direct Apply LSTM with training caching
+ @discussion compute LSTM forward and cache intermediate results to accelerate backward computation
+ - the user can query the minimum buffer size for training cache using BNNSComputeLSTMTrainingCacheCapacity
+ - training_cache_ptr == NULL means not to cache
+ - BNNS will return failure when training_cache_capacity is lower than the minimum bytes capacity of the training cache buffer that BNNSComputeLSTMTrainingCacheCapacity returned
+ @param layer_params - layer parameters
+ @param filter_params - filter parameters
+ @param training_cache_ptr - buffer to store intermediate results to accelerate backward computation. if Null, intermediate results aren't cached
+ @param training_cache_capacity - size in bytes of training_cache_ptr
+ @return 0 on success, and -1 on failure.
+
+ */
+int BNNSDirectApplyLSTMBatchTrainingCaching(const BNNSLayerParametersLSTM * layer_params,
+                                            const BNNSFilterParameters * _Nullable filter_params,
+                                            void * _Nullable training_cache_ptr,
+                                            const size_t training_cache_capacity)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+  @abstract Direct Apply an Activation/Conversion filter to several pairs of (input, output) data
+
+  @discussion
+  equal to calling BNNSCreateActivation & BNNSFilterApplyBatch & BNNSDestroy
+
+  @param layer_params Layer parameters and input, weights, output, bias and activation descriptors
+  should set i_desc.data pointing to input data and o_desc.data pointing to output data
+
+  @param filter_params Filter runtime parameters, may be NULL for default parameters
+  @param batch_size Number of (input, output) pairs to process
+  @param in_stride Increment (in values) between inputs
+  @param out_stride Increment (in values) between outputs
+
+  @return 0 on success, and -1 on failure.
+
+ */
+int BNNSDirectApplyActivationBatch(const BNNSLayerParametersActivation * layer_params,
+                                   const BNNSFilterParameters * _Nullable filter_params,
+                                   size_t batch_size,
+                                   size_t in_stride,
+                                   size_t out_stride)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+
+  @abstract Copies the contents of one BNNSNDArrayDescriptor to another of the same shape.
+  @discussion
+  Equivalent to using a contraction layer with opstring "src_* -> dest_*"
+
+  @param dest The destination tensor
+  @param src The source tensor - must not overlap in memory with the destination tensor
+
+ */
+int BNNSCopy(BNNSNDArrayDescriptor * dest,
+             BNNSNDArrayDescriptor const * src,
+             const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+ * @abstract Directly apply a broadcast matrix multiplication layer.
+ *
+ * @description
+ * Performs the same action as a broadcast matrix multiplication layer without instantiating a BNNSFilter.
+ *
+ * @param transA - if true, transposes the last two dimensions of A
+ * @param transB - if true, transposes the last two dimensions of B
+ * @param alpha - scalar by which to scale the result
+ * @param inputA - descriptor for tensor A
+ * @param inputB - descriptor for tensor B
+ * @param output - descriptor for tensor C; on output only the data values are changed
+ * @param filter_params - filter runtime parameters, may be NULL for default parameters
+ */
+void BNNSDirectApplyBroadcastMatMul(const bool transA,
+                                    const bool transB,
+                                    const float alpha,
+                                    const BNNSNDArrayDescriptor * inputA,
+                                    const BNNSNDArrayDescriptor * inputB,
+                                    const BNNSNDArrayDescriptor * output,
+                                    const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*! @abstract Transposes a tensor by swapping two of its dimensions.
+ *
+ *  @discussion
+ *  Users should consider whether a data transposition with memory copy (i.e. this operation) is required, or if the same effect can be
+ *  achieved by just switching layout in the descriptor of the same memory (e.g. for a 2D matrix can switching from row major to column
+ *  major storage satsify the requirements). Consideration will be needed for both whether individual layers support alternative data
+ *  layouts, and runtime performance.
+ *
+ *  This routine is not presented as a layer, but as a data manipulation. If deployed in a training scenario, observe that backpropagation
+ *  can be achieved by applying exactly the same operation to the output delta as was applied to the original input.
+ *
+ *  This operation is equivalent to using the TensorContraction layer with operation string similar to "x_*ij -> y_*ji", only with the appropriate
+ *  axes represented for the transposition.
+ *
+ *  In place operation is NOT supported.
+ *
+ *  @param dest Descriptor for the destination tensor
+ *  @param src Descriptor for the source tensor
+ *  @param axis0 First axis of transposition
+ *  @param axis1 Second axis of transposition
+ *  @param filter_params Filter runtime parameters, may be NULL for default parameters
+ */
+int BNNSTranspose(BNNSNDArrayDescriptor *dest,
+                  const BNNSNDArrayDescriptor *src,
+                  size_t axis0, size_t axis1,
+                  const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+  @abstract Apply Reduction on selected axis
+ @param layer_params  Layer parameters: input descriptor, output descriptor, reduce function and epsilon
+                      need to set the pointers:
+                      layer_params.i_desc.data - pointer to input buffer
+                      layer_params.o_desc.data - pointer to output buffer
+                      layer_params.w_desc.data - pointer to weights buffer (set to NULL if not needed)
+  @param filter_params Filter runtime parameters, may be NULL for default parameters
+  @return 0 on success, and -1 on failure.
+*/
+int BNNSDirectApplyReduction(const BNNSLayerParametersReduction * layer_params,
+                             const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+ @abstract create and return a new tensor of bool type by comparing two input tensors
+
+ @discussion
+       compare two input tensors and generate a tensor of bool type containing the results of element-by-element comparison
+
+ @param  in0  pointer to the tensor descriptor of type BNNSNDArrayDescriptor for comparison/logical operations - left side of the operator
+ @param  in1  pointer to the tensor descriptor of type BNNSNDArrayDescriptor for comparison/logical operations - right side of the operator
+ @param  op   type of comparison in BNNSRelationalOperator type
+ @param  out  pointer to the tensor descriptor of type BNNSNDArrayDescriptor for the output of comparison.
+             The active dimensions should match those of inA/inB, and the type should be BNNSDataTypeBoolean8.
+ @return the error code of the processing - error only if I/O tensor descriptors have invalid or mismatching information
+ */
+int BNNSCompareTensor(const BNNSNDArrayDescriptor * in0, const BNNSNDArrayDescriptor * in1, BNNSRelationalOperator op, BNNSNDArrayDescriptor * out)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+ @abstract Returns top K values
+ @discussion
+   Returns a sparse vector of the top K entries from the input.
+   In the case of ties that span the top-K boundary, only the lexigraphically first entries will be returned.
+ @param K Number of entries to find
+ @param axis Axis along which to find top K entries
+ @param batch_size Number of batches
+ @param input The input tensor
+ @param input_batch_stride The batch stride for input.data
+ @param best_values Descriptor of a K-length vector. On return contains the K best values in descending order.
+ @param best_values_batch_stride The batch stride for best_values
+ @param best_indices Descriptor of a K-length vector. On return contains the indices of the K best values in descending order.
+ @param best_indices_batch_stride The batch stride in size_t elements for best_indices
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
+ @return Zero on success, non-zero on failure.
+ */
+int BNNSDirectApplyTopK(size_t K, size_t axis, size_t batch_size,
+                        const BNNSNDArrayDescriptor *input, size_t input_batch_stride,
+                        BNNSNDArrayDescriptor *best_values, size_t best_values_batch_stride,
+                        BNNSNDArrayDescriptor *best_indices, size_t best_indices_batch_stride,
+                        const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+ @abstract Given a tensor index for each member of a batch, returns a boolean vector indicating whether each index
+            corresponds to a top-k value of the input.
+ @discussion
+  Consider the 4x4 tensor in a batch size of 3:
+    X(:,:,0) = [ 1 3 5 7 ]         X(:,:,1) = [ 1 8 3 4 ]         X(:,:,2) = [ 4 8 7 7 ]
+           [ 2 5 1 9 ]                       [ 8 1 3 5 ]                        [ 4 3 8 5 ]
+           [ 1 5 3 2 ]                       [ 1 7 2 3 ]                        [ 5 7 3 1 ]
+  and the test indices:
+    T(:, 0) = (0, 3, 1)
+    T(:, 1) = (2, 2, 0)
+    T(:, 2) = (3, 2, 1)
+  with K= 2 and axis=1, the result would be:
+     (F, F, T)      from comparing values (1, 1, 5) against the top K sets (5, 7), (5, 9), (3,5) in the first batch
+     (F, F, F)      from comparing values (3, 3, 1) against the top K set (4, 8), (5, 8), (3,7) in the second batch
+     (T, T, T)      from comparing values (7, 8, 7) against the top K set (7, 8), (5, 8), (5, 7) in the third batch
+  Observe that in the case of ties, all possible entries are included in the top K.
+ @param K Number of entries to find
+ @param axis Axis along which to find top K entries
+ @param batch_size Number of batches
+ @param input The input tensor
+ @param input_batch_stride The batch stride for input.data
+ @param test_indices Test index tensor, shape must match that of input, with the given axis removed
+ @param test_indices_batch_stride The batch stride for test_indices.data
+ @param output The boolean output tensor
+ @param output_batch_stride The batch stride for output.data, of shape matching test_indices
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
+ @return Zero on success, non-zero on failure.
+ */
+int BNNSDirectApplyInTopK(size_t K, size_t axis, size_t batch_size,
+                          const BNNSNDArrayDescriptor *input, size_t input_batch_stride,
+                          const BNNSNDArrayDescriptor *test_indices, size_t test_indices_batch_stride,
+                          BNNSNDArrayDescriptor *output, size_t output_batch_stride,
+                          const BNNSFilterParameters * _Nullable filter_params)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+
+#pragma mark - Direct Apply Backward
+
+/*!
+ @abstract Direct Apply LSTM with training caching
+ @discussion compute LSTM backward
+ @param layer_params - layer parameters
+ @param layer_delta_params - layer delta parameters (include inputs & outputs for backward)
+ @param filter_params - filter parameters
+ @param training_cache_ptr - buffer with intermediate results to accelerate backward computation. if Null, intermediate results weren't cached and forward pass will be recomupted
+ @param training_cache_capacity - size in bytes of training_cache_ptr. return failure when training_cache_capacity is lower than the minimum bytes capacity of the training cache
+ @return 0 on success, and -1 on failure.
+*/
+int BNNSDirectApplyLSTMBatchBackward(const BNNSLayerParametersLSTM * layer_params,
+                                     const BNNSLayerParametersLSTM * layer_delta_params,
+                                     const BNNSFilterParameters * _Nullable filter_params,
+                                     const void * _Nullable training_cache_ptr,
+                                     const size_t training_cache_capacity)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+#pragma mark - Utility
+
+/*!
+ @abstract Get NDArray descriptor containing reference to filter data member
+
+ @discussion
+ Some filters have potentially trainiable parameters embedded in the filter structure (for example activation layers often have an alpha or beta parameter).
+ To facilitate training or otherwise modifying these parameters after layer creation, we provide the following function.
+ Note that the pointer is only valid until the BNNSFilter is destroyed, and that care must be taken if the filter is used on multiple threads.
+
+ @param filter Filter to obtain pointer into
+ @param target enum specifying what a pointer is required to
+
+ @returns On success, a BNNSNDArrayDescriptor describing the requested parameter.
+          On failure, a BNNSNDArrayDescriptor with data member set to NULL.
+ */
+BNNSNDArrayDescriptor BNNSGetPointer(BNNSFilter filter, BNNSPointerSpecifier target)
+__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+#pragma mark - Deprecated Filter Creation Functions
+
+/*!
+
+ @abstract Create a convolution layer filter (DEPRECATED,  Use BNNSFilterCreateLayerConvolution)
+
+ @discussion
+ Creates a filter applying the convolution described in <tt>layer_params</tt>.
+ Some combinations of the parameters may not be supported, in which case the call will fail.
+
+ @param in_desc Input image stack descriptor
+ @param out_desc Output image stack descriptor
+ @param layer_params Layer parameters and weights
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-@param in_desc Input image stack descriptor
-@param out_desc Output image stack descriptor
-@param layer_params Layer parameters and weights
-@param filter_params Filter runtime parameters, may be NULL for default parameters
+ @return A new non-NULL filter on success, and NULL on failure.
 
-@return A new non-NULL filter on success, and NULL on failure.
-
-*/
+ */
 BNNSFilter BNNSFilterCreateConvolutionLayer(const BNNSImageStackDescriptor * in_desc,
                                             const BNNSImageStackDescriptor * out_desc,
                                             const BNNSConvolutionLayerParameters * layer_params,
                                             const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerConvolution", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
-@abstract Create a fully connected layer filter
+ @abstract Create a fully connected layer filter (DEPRECATED,  Use BNNSFilterCreateLayerFullyConnected)
 
-@discussion
-Creates a filter applying the fully connected layer described in <tt>layer_params</tt>.
-Some combinations of the parameters may not be supported, in which case the call will fail.
+ @discussion
+ Creates a filter applying the fully connected layer described in <tt>layer_params</tt>.
+ Some combinations of the parameters may not be supported, in which case the call will fail.
 
-@param in_desc Input vector descriptor
-@param out_desc Output vector descriptor
-@param layer_params Layer parameters and weights
-@param filter_params Filter runtime parameters, may be NULL for default parameters
+ @param in_desc Input vector descriptor
+ @param out_desc Output vector descriptor
+ @param layer_params Layer parameters and weights
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-@return A new non-NULL filter on success, and NULL on failure.
+ @return A new non-NULL filter on success, and NULL on failure.
 
-*/
+ */
 BNNSFilter BNNSFilterCreateFullyConnectedLayer(const BNNSVectorDescriptor * in_desc,
                                                const BNNSVectorDescriptor * out_desc,
                                                const BNNSFullyConnectedLayerParameters * layer_params,
                                                const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerFullyConnected", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
-@abstract Create a pooling layer filter
-
-@discussion
-Creates a filter applying the pooling layer described in <tt>layer_params</tt>
+ @abstract Create a pooling layer filter (DEPRECATED,  Use BNNSFilterCreateLayerPooling)
 
-Some combinations of the parameters may not be supported, in which case the call will fail.
+ @discussion
+ Creates a filter applying the pooling layer described in <tt>layer_params</tt>
+ Some combinations of the parameters may not be supported, in which case the call will fail.
 
-@param in_desc Input image stack descriptor
-@param out_desc Output image stack descriptor
-@param layer_params Layer parameters and weights
-@param filter_params Filter runtime parameters, may be NULL for default parameters
+ @param in_desc Input image stack descriptor
+ @param out_desc Output image stack descriptor
+ @param layer_params Layer parameters and weights
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-@return A new non-NULL filter on success, and NULL on failure.
+ @return A new non-NULL filter on success, and NULL on failure.
 
-*/
+ */
 BNNSFilter BNNSFilterCreatePoolingLayer(const BNNSImageStackDescriptor * in_desc,
                                         const BNNSImageStackDescriptor * out_desc,
                                         const BNNSPoolingLayerParameters * layer_params,
                                         const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerPooling", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
-@abstract Create a vector conversion/activation layer filter
+ @abstract Create a vector conversion/activation layer filter (DEPRECATED,  Use BNNSFilterCreateLayerActivation)
 
-@discussion
-Creates a filter applying the given activation function and conversions to vectors. Input and output vectors must have the same size.
+ @discussion
+ Creates a filter applying the given activation function and conversions to vectors. Input and output vectors must have the same size.
 
-@param in_desc Input vector descriptor
-@param out_desc Output vector descriptor
-@param activation Activation function to apply and its parameters
-@param filter_params Filter runtime parameters, may be NULL for default parameters
+ @param in_desc Input vector descriptor
+ @param out_desc Output vector descriptor
+ @param activation Activation function to apply and its parameters
+ @param filter_params Filter runtime parameters, may be NULL for default parameters
 
-@return A new non-NULL filter on success, and NULL on failure.
+ @return A new non-NULL filter on success, and NULL on failure.
 
-*/
+ */
 BNNSFilter BNNSFilterCreateVectorActivationLayer(const BNNSVectorDescriptor * in_desc,
                                                  const BNNSVectorDescriptor * out_desc,
                                                  const BNNSActivation * activation,
                                                  const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
-
-/*!
-
-@abstract Apply a filter
-
-@param filter Filter to apply
-@param in Pointer to the input data
-@param out Pointer to the output data
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerActivation", macos(10.13, 10.16), ios(11.0, 14.0), watchos(4.0, 7.0), tvos(11.0, 14.0));
 
-@return 0 on success, and -1 on failure.
-*/
-int BNNSFilterApply(BNNSFilter filter,const void * in,void * out)
-__API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
-
-/*!
-
-@abstract Apply a filter to a several pairs of (input, output) data
-
-@discussion
-The filter is applied for each of the <tt>batch_size</tt> inputs, and produces <tt>batch_size</tt> outputs.
-<tt>in</tt> (resp. <tt>out</tt>) is expected to point to <tt>batch_size</tt> times the input (resp. output) object size defined when the filter was created.
-
-@param filter Filter to apply
-@param batch_size Number of (input, output) pairs to process
-@param in Pointer to the input data
-@param in_stride Increment (in values) between inputs
-@param out Pointer to the output data
-@param out_stride Increment (in values) between outputs
-
-@return 0 on success, and -1 on failure.
-*/
-
-int BNNSFilterApplyBatch(BNNSFilter filter,size_t batch_size,const void * in,size_t in_stride,void * out,size_t out_stride)
-__API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
-
-/*!
-
-@abstract Destroy filter
-
-@discussion Releases all resources allocated for this filter.
-
-@param filter Filter to destroy
-*/
-void BNNSFilterDestroy(BNNSFilter filter)
-__API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
-
-// Availability
 #if !__has_include( <Availability.h> )
 #undef __API_AVAILABLE
+#undef __API_DEPRECATED_WITH_REPLACEMENT
 #endif
 
-// Nullability
 #if __has_feature(assume_nonnull)
   _Pragma("clang assume_nonnull end")
 #else
@@ -691,4 +1637,5 @@
 }
 #endif
 
+
 #endif // __BNNS_HEADER__
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_constants.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_constants.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_constants.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_constants.h	2020-06-09 02:52:31.000000000 -0400
@@ -0,0 +1,1287 @@
+//
+//  bnns_constants.h
+//  BasicNeuralNetworkSubroutines
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#ifndef __BNNS_CONSTANTS_HEADER__
+#define __BNNS_CONSTANTS_HEADER__
+
+#include <stdint.h>
+
+#if __has_feature(objc_fixed_enum) || __has_extension(cxx_strong_enums)
+#define BNNS_ENUM(_name, _type, ...) \
+        typedef enum : _type { __VA_ARGS__ } _name
+#else
+#define BNNS_ENUM(_name, _type, ...) \
+        enum { __VA_ARGS__ }; typedef _type _name
+#endif
+
+#if __has_include( <Availability.h> )
+#include <Availability.h>
+#else
+#define __API_AVAILABLE(...)
+#define __API_DEPRECATED_WITH_REPLACEMENT(...)
+#define __API_AVAILABLE(...)
+#endif
+
+/*!
+
+ @abstract Storage data type
+
+ @constant BNNSDataTypeFloatBit
+ Common bit to floating point types, this constant is not a valid type
+
+ @constant BNNSDataTypeFloat16
+ 16-bit half precision floating point
+
+ @constant BNNSDataTypeFloat32
+ 32-bit single precision floating point
+
+ @constant BNNSDataTypeIntBit
+ Common bit to signed integer types, this constant is not a valid type
+
+ @constant BNNSDataTypeInt8
+ 8-bit signed integer
+
+ @constant BNNSDataTypeInt16
+ 16-bit signed integer
+
+ @constant BNNSDataTypeIn32
+ 32-bit signed integer
+
+ @constant BNNSDataTypeUIntBit
+ Common bit to unsigned integer types, this constant is not a valid type
+
+ @constant BNNSDataTypeUInt8
+ 8-bit unsigned integer
+
+ @constant BNNSDataTypeUInt16
+ 16-bit unsigned integer
+
+ @constant BNNSDataTypeUIn32
+ 32-bit unsigned integer
+
+ @constant BNNSDataTypeIndexedBit
+ Common bit to indexed floating point types, this constant is not a valid type
+
+ @constant BNNSDataTypeIndexed2
+ 2-bit unsigned indices into a floating point conversion table (4 values)
+
+ @constant BNNSDataTypeIndexed4
+ 4-bit unsigned indices into a floating point conversion table (16 values)
+
+ @constant BNNSDataTypeIndexed8
+ 8-bit unsigned indices into a floating point conversion table (256 values)
+
+ @constant BNNSDataTypeMiscellaneousBit
+ Common bit to miscellaneous types, this constant is not a valid type
+
+ @constant BNNSDataTypeBoolean
+ bool value
+
+*/
+BNNS_ENUM(BNNSDataType, uint32_t,
+
+  BNNSDataTypeFloatBit         __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = 0x10000,
+  BNNSDataTypeFloat16          __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeFloatBit | 16,
+  BNNSDataTypeFloat32          __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeFloatBit | 32,
+
+  BNNSDataTypeIntBit           __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = 0x20000,
+  BNNSDataTypeInt1             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIntBit | 1,
+  BNNSDataTypeInt2             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIntBit | 2,
+  BNNSDataTypeInt4             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIntBit | 4,
+  BNNSDataTypeInt8             __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeIntBit | 8,
+  BNNSDataTypeInt16            __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeIntBit | 16,
+  BNNSDataTypeInt32            __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeIntBit | 32,
+
+  BNNSDataTypeUIntBit          __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = 0x40000,
+  BNNSDataTypeUInt1            __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeUIntBit | 1,
+  BNNSDataTypeUInt2            __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeUIntBit | 2,
+  BNNSDataTypeUInt4            __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeUIntBit | 4,
+  BNNSDataTypeUInt8            __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = BNNSDataTypeUIntBit | 8,
+  BNNSDataTypeUInt16           __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = BNNSDataTypeUIntBit | 16,
+  BNNSDataTypeUInt32           __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = BNNSDataTypeUIntBit | 32,
+
+  BNNSDataTypeIndexedBit       __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = 0x80000,
+  BNNSDataTypeIndexed1         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIndexedBit | 1,
+  BNNSDataTypeIndexed2         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIndexedBit | 2,
+  BNNSDataTypeIndexed4         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIndexedBit | 4,
+  BNNSDataTypeIndexed8         __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeIndexedBit | 8,
+
+  BNNSDataTypeMiscellaneousBit __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x100000,
+  BNNSDataTypeBoolean          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeMiscellaneousBit | 8,
+);
+
+/*!
+
+ @abstract Pooling layer function
+
+ @discussion
+ In the definitions below, the input sample is <tt>X<sub>i</sub></tt> and has <tt>N</tt> elements.
+
+ @constant BNNSPoolingFunctionMax
+ max(X<sub>i</sub>)
+
+ @constant BNNSPoolingFunctionAverageCountIncludePadding
+ &sum;<sub>i</sub> X<sub>i</sub> / N
+
+ @constant BNNSPoolingFunctionAverageCountExcludePadding
+ &sum;<sub>i</sub> X<sub>i</sub> / n
+ - n is number of elements that weren't zero padded
+
+ @constant BNNSPoolingFunctionUnMax
+ partial inverse of max(X<sub>i</sub>) in which all non-maximal values are set to zero
+
+ @constant BNNSPoolingFunctionL2Norm
+ <math><msqrt><mi>&sum;<sub>i</sub> X<sub>i</sub><sup>2</sup></mi></msqrt></math>
+
+*/
+BNNS_ENUM(BNNSPoolingFunction, uint32_t,
+
+  BNNSPoolingFunctionMax                        __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = 0,
+  BNNSPoolingFunctionAverageCountIncludePadding __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+  BNNSPoolingFunctionAverageCountExcludePadding __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+  BNNSPoolingFunctionUnMax                      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+  BNNSPoolingFunctionL2Norm                     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
+
+  BNNSPoolingFunctionAverage  __API_DEPRECATED_WITH_REPLACEMENT("BNNSPoolingFunctionAverageCountIncludePadding", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) = BNNSPoolingFunctionAverageCountIncludePadding,
+
+);
+
+/*!
+
+ @abstract Activation layer function
+
+ @constant BNNSActivationFunctionIdentity
+ x
+
+ @constant BNNSActivationFunctionRectifiedLinear
+ 0 if x<0, and x if x>=0
+
+ @constant BNNSActivationFunctionLeakyRectifiedLinear
+ alpha*x if x<0, and x if x>=0
+ A pointer to the alpha value can be obtained via a BNNSGetPointer() call, and the delta with respect to alpha
+ is obtained via the weights_delta field in a call to BNNSApplyBackward() or BNNSApplyBackwardBatch() of a standalone
+ Activation layer (the delta is not available in situations where the activation is fused with another layer).
+
+ @constant BNNSActivationFunctionSigmoid
+ sigmoid(x)
+
+ @constant BNNSActivationFunctionLogSigmoid
+ log(sigmoid(x))
+
+ @constant BNNSActivationFunctionTanh
+ tanh(x)
+
+ @constant BNNSActivationFunctionScaledTanh
+ alpha*tanh(x*beta)
+
+ @constant BNNSActivationFunctionAbs
+ abs(x)
+
+ @constant BNNSActivationFunctionLinear
+ alpha*x
+
+ @constant BNNSActivationFunctionClamp
+ min(max(x, alpha), beta)
+
+ @constant BNNSActivationFunctionIntegerLinearSaturate
+ Saturate<output_type>((iscale * x + ioffset) >> ishift)
+ This is an arithmetic shift, preserving sign.
+
+ @constant BNNSActivationFunctionIntegerLinearSaturatePerChannel
+ Saturate<output_type>((iscale_per_channel[channel] * x + ioffset_per_channel[channel]) >> ishift_per_channel[channel]) for each channel
+ This is an arithmetic shift, preserving sign.
+
+ @constant BNNSActivationFunctionSoftmax
+ softmax(x)_i = exp(x_i) / ( sum_i exp(x_i) ).
+
+ @constant BNNSActivationFunctionGELUApproximation
+ GELUApproximation(x)_i = 0.5f * x * (1.0f + tanh(alpha*(x + beta * x * x * x))).
+
+ @constant BNNSActivationFunctionGumbel
+ Gumbel_i =  −log(−log(alpha*Uniform(0,1)+beta)+beta)
+
+ @constant BNNSActivationFunctionGumbelMax
+ GumbelMax(X)_i = MAX(−log(−log(alpha*Uniform(0,1)+beta)+beta) + Xj)
+
+ @constant BNNSActivationFunctionHardSigmoid
+ HardSigmoid(x) = max(0, min(1, alpha*x + beta))
+
+ @constant BNNSActivationFunctionSoftplus
+ Softplus(x) = alpha * log( 1 + exp(beta*x) )
+
+ @constant BNNSActivationFunctionSoftsign
+ Softsign(x) = x / (1 + |x| )
+
+ @constant BNNSActivationFunctionELU
+ ELU(x) = alpha*(exp(x) - 1) if x < 0, and x if x >= 0
+
+ @constant BNNSActivationFunctionSELU
+ SELU(x) = 1.0507009873554804934193349852946*(1.6732632423543772848170429916717*(exp(x) - 1)) if x < 0,
+         and 1.0507009873554804934193349852946*x if x >= 0
+
+ @constant BNNSActivationFunctionCELU
+ ELU(x) = alpha*(exp(x/alpha) - 1) if x < 0, and x if x >= 0
+
+ @constant BNNSActivationFunctionClampedLeakyRectifiedLinear
+ CLReLU(x) = min( alpha*x, beta) if x < 0, and min(x, beta) if  x >= 0
+
+ @constant BNNSActivationFunctionLinearWithBias
+ alpha*x + beta
+
+ @constant BNNSActivationFunctionLogSoftmax
+ log_softmax(x)_i = log( exp(x_i) / ( sum_i exp(x_i) ) ).
+
+ @constant BNNSActivationFunctionHardShrink
+ 0 if abs(x) < abs(alpha), and x otherwise
+
+ @constant BNNSActivationFunctionSoftShrink
+ 0 if abs(x) < abs(alpha), and x-copysign(alpha, x) otherwise
+
+ @constant BNNSActivationFunctionTanhShrink
+ TanhShrink(x) = x − tanh(x)
+
+ @constant BNNSActivationFunctionThreshold
+ beta if x <= alpha, and x otherwise
+
+ @constant BNNSActivationFunctionPReLUPerChannel
+ alpha_c*x if x<0, and x if x>=0      (i.e. Leaky ReLU with per-channel alpha values)
+ This activation is only valid for use with layouts of type BNNSDataLayoutImageCHW.
+ The provided alpha value is used to initialize an array of alpha_c values, one per channel: if a PReLU with a shared alpha
+ across all channels is required, use BNNSActivationFunctionLeakyRectifiedLinear with BNNSGetPointer().
+ These values can then be updated (i.e. trained) individually using pointers obtained via BNNSGetPointer() calls.
+ The delta vector with respect to alpha_c is obtained via the weights_delta field in a call to BNNSApplyBackward() or
+ BNNSApplyBackwardBatch() of a standalone Activation layer (the delta is not available if situations where the activation is fused with another layer).
+
+ @constant BNNSActivationFunctionGELUApproximation2
+ GELUApproximation2(x) = x*(ReLU6(x + 3.0) * 1.0/6.0)
+
+*/
+BNNS_ENUM(BNNSActivationFunction, uint32_t,
+
+  BNNSActivationFunctionIdentity                         __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) =  0,
+  BNNSActivationFunctionRectifiedLinear                  __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) =  1,
+  BNNSActivationFunctionLeakyRectifiedLinear             __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) =  2,
+  BNNSActivationFunctionSigmoid                          __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) =  3,
+  BNNSActivationFunctionTanh                             __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) =  4,
+  BNNSActivationFunctionScaledTanh                       __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) =  5,
+  BNNSActivationFunctionAbs                              __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) =  6,
+  BNNSActivationFunctionLinear                           __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) =  7,
+  BNNSActivationFunctionClamp                            __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) =  8,
+  BNNSActivationFunctionIntegerLinearSaturate            __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) =  9,
+  BNNSActivationFunctionIntegerLinearSaturatePerChannel  __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = 10,
+  BNNSActivationFunctionSoftmax                          __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = 11,
+  BNNSActivationFunctionGELUApproximation                __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 12,
+  BNNSActivationFunctionGumbel                           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 13,
+  BNNSActivationFunctionGumbelMax                        __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 14,
+  BNNSActivationFunctionHardSigmoid                      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 15,
+  BNNSActivationFunctionSoftplus                         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 16,
+  BNNSActivationFunctionSoftsign                         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 17,
+  BNNSActivationFunctionELU                              __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 18,
+  BNNSActivationFunctionClampedLeakyRectifiedLinear      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 19,
+  BNNSActivationFunctionLinearWithBias                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 20,
+  BNNSActivationFunctionLogSoftmax                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 21,
+  BNNSActivationFunctionLogSigmoid                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 22,
+  BNNSActivationFunctionSELU                             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 23,
+  BNNSActivationFunctionCELU                             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 24,
+  BNNSActivationFunctionHardShrink                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 25,
+  BNNSActivationFunctionSoftShrink                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 26,
+  BNNSActivationFunctionTanhShrink                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 27,
+  BNNSActivationFunctionThreshold                        __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 28,
+  BNNSActivationFunctionPReLUPerChannel                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 29,
+  BNNSActivationFunctionGELUApproximation2               __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 30,
+
+);
+
+/*!
+
+  @abstract Filter flags
+
+  @constant BNNSFlagsUseClientPtr
+
+  Instructs the filter to keep the pointers provided by the client at creation time (weights, bias), and work directly from this data. In that
+  case, the client must ensure these pointers remain valid through the entire lifetime of the filter.
+
+  If not set, the filter creation function must allocate buffers, and keep an internal copy of the data. In that case, the client doesn't have
+  to keep the pointers valid after the filter is created.
+
+*/
+BNNS_ENUM(BNNSFlags, uint32_t,
+
+          BNNSFlagsUseClientPtr  __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = 0x0001,
+          );
+
+/*!
+
+ @abstract Loss layer function
+
+ @constant BNNSLossFunctionSoftmaxCrossEntropy
+ perform softmax on input logits and compute cross entropy loss with one hot encoded labels.
+ labels can be smoothed according to smoothing factor, loss can be scaled with scalar or vector weight and reduced according to reduction function
+ for each sample in the batch:
+    p = softmax(in sample)
+    labels = one hot encoded lables for in sample
+    weight = scaling factor
+    sample loss = (1/number_of_classes)*(-1*sum_over_all_classes_i(labels[i]*log(p[i])*weight)
+
+ @constant BNNSLossFunctionSigmoidCrossEntropy
+ perform sigmoid on input logits and compute cross entropy loss for each class independently.
+ labels can be smoothed according to smoothing factor, loss can be scaled with scalar or weight matrix (matrix size = number_of_classes*batch_size) and reduced according to reduction function
+ for each class in each sample in the batch:
+    weight = scaling factor
+    sample class loss[i] = weight*(-label[i]*log(sigmoid(logit[i])) - (1-label[i])*log(1-sigmoid(logit[i])))
+
+ loss = reduction(all batch sample class loss)
+
+ @constant BNNSLossFunctionMeanSquareError
+ performs mean square error (MSE) computation between input logits and one hot encoded labels.
+ loss can be scaled with scalar or weight matrix (matrix size = number_of_classes*batch_size) and reduced according to reduction function
+ for each class in each sample in the batch:
+    weight = scaling factor
+    sample class mse[i] = weight * (logit[i] - label[i]) * (logit[i] - label[i])
+
+ loss = reduction(all batch sample class loss)
+
+ @constant BNNSLossFunctionHuber
+ performs huber loss computation between input logits and one hot encoded labels.
+ loss can be scaled with scalar or weight matrix (matrix size = number_of_classes*batch_size) and reduced according to reduction function
+ for each class in each sample in the batch:
+    weight = scaling factor
+    error[i] = logit[i] - label[i]
+    abs(error[i]) <= delta : huber[i] = weight * 0.5 * error[i] * error[i]
+    abs(error[i]) > delta :  huber[i] = weight * delta * (abs(error) - 0.5 * delta)
+
+ loss = reduction(all batch sample loss)
+
+ @constant BNNSLossFunctionYolo
+ performs yolo loss computation between prediction and ground truth labels
+ Implementation is based on yolo papers, such as the following:
+ You Only Look Once: Unified, Real-Time Object Detection: https://arxiv.org/abs/1506.02640
+ SSD: Single Shot MultiBox Detector: https://arxiv.org/abs/1512.02325
+ YOLO9000: Better, Faster, Stronger:  https://arxiv.org/abs/1612.08242
+
+ prediction represented as: |x,y,w,h,conf,c1,c2...cn| * number of anchors * number of cells in grid
+ ground_truth represented as: |x,y,w,h,conf,c1,c2...cn| * number of anchors * number of cells in grid
+ It is assumed that ground truth confidence is 0 if there is no object in the current cell, or 1 if there is an object  in the current cell
+ It is also assumed that ground truth is duplicated for all anchors in a given cell.
+
+ The loss function is a hybrid of the following functions:
+ x,y: MSE
+ w,h: Huber
+ confidence: Sigmoid Cross Entropy
+ classification: Softmax Cross Entropy
+
+ loss = sum of all loss componenets (x,y,w,h,conf,class)
+
+ @constant BNNSLossFunctionLog
+ performs log loss computation between labels (ground truth output tensor) and predictions (predicted outputs).
+ loss can be scaled with scalar or weight matrix (matrix size = number_of_classes*batch_size) and reduced according to reduction function
+ for each class in each sample in the batch:
+    weight = scaling factor
+    p_i = predictions[i] + epsilon;
+    pm1_i = 1 - predictions[i] + epsilon;
+    t_i = labels[i];
+    log_loss[i] = -t_i *log( p_i ) - (1 - t_i) * log( pm1_i );
+    in_delta[i] = (p_i - t_i)/(p_i*pm1_i);
+
+ loss = reduction(all batch sample class loss)
+
+ @constant BNNSLossFunctionCosineDistance
+ performs cosine distance loss computation between labels (ground truth output tensor) and predictions (predicted outputs).
+ both labels and predictions SHOULD be unit-normalized.
+ loss can be scaled with scalar or weight matrix (matrix size = number_of_classes*batch_size) and reduced according to reduction function
+ for each class in each sample in the batch:
+    weight = scaling factor
+    p_i = predictions[i];
+    t_i = labels[i];
+    loss = 1. - SUM (weight * t_i * p_i );
+    in_delta[i] = -t_i + (1-loss)) * p_i;
+
+ loss = reduction(all batch sample class loss)
+
+ @constant BNNSLossFunctionHinge
+ performs Hinge loss computation between labels (ground truth output tensor, 0 or 1) and logits (unbpunded 0-centered binary predictions).
+ loss can be scaled with scalar or weight matrix (matrix size = number_of_classes*batch_size) and reduced according to reduction function
+ for each class in each sample in the batch:
+    weight = scaling factor
+    t_i = 2*labels[i] - 1;  // convert 0 or 1 to -1 or 1
+    loss = max(0, 1 - t_i * logits_i;
+
+    in_delta[i] = -1 if logits_i <= 1 and t_i == 1
+                   0 if logits_i > 1 and t_i == 1
+                   1 if logits_i >= -1 and t_i == -1
+                   0 if logits_i < -1 and t_i == -1
+
+
+ loss = reduction(all batch sample class loss)
+
+ @constant BNNSLossFunctionMeanAbsoluteError
+ performs mean absolute error (MAE) computation between input prediction and labels.
+ loss can be scaled with scalar or weight matrix (matrix size = number_of_classes*batch_size) and reduced according to reduction function
+ for each class in each sample in the batch:
+    weight = scaling factor
+    sample class mae[i] = weight * absolute(prediction[i] - label[i]);
+
+    in_delta[i] = 1 if prediction_i >= label_i
+                 -1 otherwisze
+
+ loss = reduction(all batch sample class loss)
+
+ @constant BNNSLossFunctionCategoricalCrossEntropy
+ performs categorical cross entropy (softmax activation plus a cross entropy loss) computation between input prediction and labels.
+ loss can be scaled with scalar or weight matrix (matrix size = number_of_classes*batch_size) and reduced according to reduction function
+ for each class in each sample in the batch:
+    weight = scaling factor
+    numM = number of nonzero labels;
+    scale_factor = 1/numM;
+    logprobs = 0;
+    for each element c in labels
+       if (labels[r,c] != 0) logprobs += -log(probs[c]) * labels[c] * weight[c] * scale_factor;
+
+       if (labels[r,c] != 0)
+          in_delta[r,c] = weight[c] * (probs[c] - scale_factor);
+       else
+          in_delta[r,c] = probs[c];
+
+ loss = reduction(all batch sample class loss)
+
+ */
+BNNS_ENUM(BNNSLossFunction, uint32_t,
+
+          BNNSLossFunctionSoftmaxCrossEntropy      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  1,
+          BNNSLossFunctionSigmoidCrossEntropy      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  2,
+          BNNSLossFunctionMeanSquareError          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  3,
+          BNNSLossFunctionHuber                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  4,
+          BNNSLossFunctionYolo                     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  5,
+          BNNSLossFunctionLog                      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  6,
+          BNNSLossFunctionCosineDistance           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  7,
+          BNNSLossFunctionHinge                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  8,
+          BNNSLossFunctionMeanAbsoluteError        __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  9,
+          BNNSLossFunctionCategoricalCrossEntropy  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
+          );
+
+/*!
+
+ @abstract Loss layer reduction function
+
+ @constant BNNSLossReductionNone
+ No reduction. Output loss size equal to input size.
+
+ @constant BNNSLossReductionSum
+ Sum the loss of all samples in the batch.
+
+ @constant BNNSLossReductionWeightedMean
+ Sum the loss of all samples in the batch and divide by the sum of all weights.
+ 0 is returned if the sum of all weights is 0.
+
+ @constant BNNSLossReductionMean
+ Sum the loss of all samples in the batch and divide by number of samples.
+
+ @constant  BNNSLossReductionNonZeroWeightMean
+ Sum the loss of all samples in the batch and divide by number of non zero weights.
+ 0 is returned in case all weights are zero.
+
+ */
+BNNS_ENUM(BNNSLossReductionFunction, uint32_t,
+
+          BNNSLossReductionNone               __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSLossReductionSum                __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSLossReductionWeightedMean       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSLossReductionMean               __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+          BNNSLossReductionNonZeroWeightMean  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
+          );
+
+/*!
+
+ @abstract Arithmetic function
+
+ @constant BNNSArithmeticAdd
+ Arithmetic function add
+ element-wise computation of out = in1+in2
+ in-place computation is supported for forward and gradient
+ arithmetic_function_fields must point to BNNSArithmeticBinary structure
+
+ @constant BNNSArithmeticSubtract
+ Arithmetic function subtract
+ element-wise computation of out = in1-in2
+ in-place computation is supported for forward and gradient
+ arithmetic_function_fields must point to BNNSArithmeticBinary structure
+
+ @constant BNNSArithmeticMultiply
+ Arithmetic function multiply
+ element-wise computation of out = in1*in2
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticBinary structure
+
+ @constant BNNSArithmeticDivide
+ Arithmetic function divide
+ element-wise computation of out = in1/in2
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticBinary structure
+
+ @constant BNNSArithmeticSquareRoot
+ Arithmetic function square root
+ element-wise computation of out = √in
+ in-place computation is supported for inference
+ in-place computation is supported for gradient if activation function is identity
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticReciprocalSquareRoot
+ Arithmetic function reciprocal square root
+ element-wise computation of out = 1/√in
+ in-place computation is supported for inference
+ in-place computation is supported for gradient if activation function is identity
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticCeil
+ Arithmetic function ceil
+ element-wise computation of out = ceil(in)
+ in-place computation is supported for forward and gradient
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticFloor
+ Arithmetic function floor
+ element-wise computation of out = floor(in)
+ in-place computation is supported for forward and gradient
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticRound
+ Arithmetic function round
+ element-wise computation of out = round(in)
+ in-place computation is supported for forward and gradient
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticSin
+ Arithmetic function sine
+ element-wise computation of out = sin(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticCos
+ Arithmetic function cosine
+ element-wise computation of out = cos(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticTan
+ Arithmetic function tangent
+ element-wise computation of out = tan(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticAsin
+ Arithmetic function inverse sine
+ element-wise computation of out = asin(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticAcos
+ Arithmetic function inverse cosine
+ element-wise computation of out = acos(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticAtan
+ Arithmetic function inverse tangent
+ element-wise computation of out = atan(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticSinh
+ Arithmetic function hyperbolic sine
+ element-wise computation of out = sinh(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticCosh
+ Arithmetic function hyperbolic cosine
+ element-wise computation of out = cosh(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticTanh
+ Arithmetic function hyperbolic tangent
+ element-wise computation of out = tanh(in)
+ in-place computation is supported for inference
+ in-place computation is supported for gradient if activation function is identity
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticAsinh
+ Arithmetic function inverse hyperbolic sine
+ element-wise computation of out = asinh(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticAcosh
+ Arithmetic function inverse hyperbolic cosine
+ element-wise computation of out = acosh(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticAtanh
+ Arithmetic function inverse hyperbolic tangent
+ element-wise computation of out = atanh(in)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticPow
+ Arithmetic function power
+ element-wise computation of out = in1**in2
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticBinary structure
+
+ @constant BNNSArithmeticExp
+ Arithmetic function exp
+ element-wise computation of e raised to the power of x. out = e^x
+ in-place computation is supported for inference
+ in-place computation is supported for gradient if activation function is identity
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticExp2
+ Arithmetic function exp2
+ element-wise computation of 2 raised to the power of x. out = 2^x
+ in-place computation is supported for inference
+ in-place computation is supported for gradient if activation function is identity
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticLog
+ Arithmetic function log
+ element-wise computation of the natural logarithm of x. out = log(x)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticLog2
+ Arithmetic function log2
+ element-wise computation of the base 2 logarithm of x. out = log2(x)
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticUnary structure
+
+ @constant BNNSArithmeticMultiplyNoNaN
+ Arithmetic function multiply, returns 0 if the in2 is zero, even if in1 is NaN or infinite
+ element-wise computation of out = in1*in2
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticBinary structure
+
+ @constant BNNSArithmeticDivideNoNaN
+ Arithmetic function divide, returns 0 if the in2 is zero.
+ element-wise computation of out = in1/in2
+ in-place computation is supported for inference only
+ arithmetic_function_fields must point to BNNSArithmeticBinary structure
+
+ */
+BNNS_ENUM(BNNSArithmeticFunction, uint32_t,
+
+          BNNSArithmeticAdd                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  0,
+          BNNSArithmeticSubtract              __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  1,
+          BNNSArithmeticMultiply              __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  2,
+          BNNSArithmeticDivide                __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  3,
+          BNNSArithmeticSquareRoot            __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  4,
+          BNNSArithmeticReciprocalSquareRoot  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  5,
+          BNNSArithmeticCeil                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  6,
+          BNNSArithmeticFloor                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  7,
+          BNNSArithmeticRound                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  8,
+          BNNSArithmeticSin                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  9,
+          BNNSArithmeticCos                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
+          BNNSArithmeticTan                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
+          BNNSArithmeticAsin                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 12,
+          BNNSArithmeticAcos                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 13,
+          BNNSArithmeticAtan                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 14,
+          BNNSArithmeticSinh                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 15,
+          BNNSArithmeticCosh                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 16,
+          BNNSArithmeticTanh                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 17,
+          BNNSArithmeticAsinh                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 18,
+          BNNSArithmeticAcosh                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 19,
+          BNNSArithmeticAtanh                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 20,
+          BNNSArithmeticPow                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 21,
+          BNNSArithmeticExp                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 22,
+          BNNSArithmeticExp2                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 23,
+          BNNSArithmeticLog                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 24,
+          BNNSArithmeticLog2                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 25,
+          BNNSArithmeticMultiplyNoNaN         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 26,
+          BNNSArithmeticDivideNoNaN           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 27,
+          );
+
+/*!
+
+ @abstract BNNS Descriptor Data type
+
+ @constant BNNSConstant
+ A constant that does not have a gradient.
+ the constant is broadcasted across batch samples if batch size > 1
+
+ @constant BNNSSample
+ A sample such as input or output.
+ batch size is taken into account and it has a different gradient for each sample in the batch.
+
+ @constant BNNSParameter
+ A trainable parameter such as weights or bias.
+ the parameter is broadcasted across batch samples if batch size > 1
+ the parameter gradient is summed across the batch samples
+
+ */
+BNNS_ENUM(BNNSDescriptorType, uint32_t,
+
+          BNNSConstant   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSSample     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSParameter  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2
+          );
+
+/*!
+
+ @abstract Optimizer layer function
+
+ @constant BNNSOptimizerFunctionSGDMomentum
+ Update parameters according to Stochastic Gradient Descent (SGD) with momentum algorithm.
+
+ @constant BNNSOptimizerFunctionAdam
+ Update parameters according to Adam algorithm.
+
+ @constant BNNSOptimizerFunctionRMSProp
+ Update parameters according to RMSProp algorithm.
+
+ */
+BNNS_ENUM(BNNSOptimizerFunction, uint32_t,
+
+          BNNSOptimizerFunctionSGDMomentum  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSOptimizerFunctionAdam         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSOptimizerFunctionRMSProp      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+          );
+
+/*!
+
+ @abstract Optimizer regularization function
+
+ @constant BNNSOptimizerRegularizationNone
+ No Regularization
+
+ @constant BNNSOptimizerRegularizationL1
+ L1 Regularization
+
+ @constant BNNSOptimizerRegularizationL2
+ L2 Regularization
+
+ */
+BNNS_ENUM(BNNSOptimizerRegularizationFunction, uint32_t,
+
+          BNNSOptimizerRegularizationNone  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSOptimizerRegularizationL1    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSOptimizerRegularizationL2    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+
+          );
+
+/*!
+
+ @abstract Optimizer SGD with momentum variant
+
+ @constant BNNSSGDMomentumVariant0
+ V[t+1] = m*V[t] - g*lr
+ Nesterov diabled: W[t+1] += V[t+1]
+ Nesterov enabled: W[t+1] += V[t+1]+m*(V[t+1]-V[t])
+
+ @constant BNNSSGDMomentumVariant1
+ V[t+1] = m*V[t]+g
+ Nesterov disabled: W[t+1] -= V[t+1]*lr
+ Nesterov enabled: W[t+1] -= (m*V[t+1]+g)*lr
+
+ @constant BNNSSGDMomentumVariant2
+ Nesterov disabled:
+ V[t+1] = m*V[t] + lr*g
+ W[t+1] -= V[t+1]
+ Nesterov enabled:
+ V[t+1] = m*V[t]+g
+ W[t+1] -= lr*(g+V[t+1]*m)
+ */
+BNNS_ENUM(BNNSOptimizerSGDMomentumVariant, uint32_t,
+
+          BNNSSGDMomentumVariant0  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSSGDMomentumVariant1  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSSGDMomentumVariant2  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+
+          );
+
+/*!
+
+ @abstract filter type
+
+ @constant BNNSConvolution
+ Convolution filter
+
+ @constant BNNSFullyConnected
+ Fully connected filter
+
+ @constant BNNSBatchNorm
+ Batchnorm filter
+
+ @constant BNNSInstanceNorm
+ Instance normalization filter
+
+ @constant BNNSLayerNorm
+ Layer normalization filter
+
+ @constant BNNSGroupNorm
+ Group normalization filter
+ */
+BNNS_ENUM(BNNSFilterType, uint32_t,
+
+          BNNSConvolution     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSFullyConnected  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSBatchNorm       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSInstanceNorm    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+          BNNSLayerNorm       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
+          BNNSGroupNorm       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 5,
+          );
+
+/*!
+
+ @abstract Reduction layer functions
+
+ @constant BNNSReduceFunctionMax
+ max(X)
+
+ @constant BNNSReduceFunctionMin
+ min(X)
+
+ @constant BNNSReduceFunctionArgMax
+ arg max(X)
+ i.e. the index of the maximum value
+
+ @constant BNNSReduceFunctionArgMin
+ arg min(X)
+ i.e. the index of the minimum value
+
+ @constant BNNSReduceFunctionMean
+ mean(X) = sum(X) / size(X)
+
+ @constant BNNSReduceFunctionMeanNonZero
+ Y = {X_i such as Weight_i != 0}
+ MeanNonZero(X) = sum(Y) / size(Y)
+
+ @constant BNNSReduceFunctionSum
+ sum(X)
+
+ @constant BNNSReduceFunctionSumSquare
+ sum(X_i * X_i)
+
+ @constant BNNSReduceFunctionSumLog
+ SumLog(X) = sum log(X_i + epsilon)
+
+ @constant BNNSReduceFunctionL1Norm
+ L1Norm(X) = sum | X_i |
+ i.e. sum of the absolute value of each element
+
+ @constant BNNSReduceFunctionLogicalOr
+  AnyOf(X) = X_0 || X_1 || ... X_n
+
+ @constant BNNSReduceFunctionLogicalAnd
+  AllOf(X) = X_0 && X_1 && ... X_n
+
+ @constant BNNSReduceFunctionAny
+  Alias of BNNSReduceFunctionLogicalOr
+
+ @constant BNNSReduceFunctionAll
+  Alias of BNNSReduceFunctionLogicalAnd
+ */
+BNNS_ENUM(BNNSReduceFunction, uint32_t,
+
+          BNNSReduceFunctionMax          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSReduceFunctionMin          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSReduceFunctionArgMax       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSReduceFunctionArgMin       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+          BNNSReduceFunctionMean         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
+          BNNSReduceFunctionMeanNonZero  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 5,
+          BNNSReduceFunctionSum          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 6,
+          BNNSReduceFunctionSumSquare    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 7,
+          BNNSReduceFunctionSumLog       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 8,
+          BNNSReduceFunctionL1Norm       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 9,
+          BNNSReduceFunctionLogicalOr    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
+          BNNSReduceFunctionLogicalAnd   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
+
+          // Friendly aliases
+          BNNSReduceFunctionAny           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSReduceFunctionLogicalOr,
+          BNNSReduceFunctionAll           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSReduceFunctionLogicalAnd,
+          );
+
+/*!
+ @discussion LSTM layer flags
+ @constant BNNSLayerFlagsLSTMBidirectional - enable bidirectional LSTM
+ @constant BNNSLayerFlagsLSTMDefaultActivations - ignore forget_gate_layer.activation, input_gate_layer.activation, candidate_gate_layer.activation, output_gate_layer.activation and hidden_activation and use default activations (see BNNSLayerParametersLSTM)
+ */
+BNNS_ENUM(BNNSLayerFlags, uint32_t,
+
+          BNNSLayerFlagsLSTMBidirectional       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x0001,
+          BNNSLayerFlagsLSTMDefaultActivations  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x0002,
+          );
+
+/*!
+
+ @abstract Data layout and dimension
+
+ @discussion The layout defines the nature of the data stored in a N-dimensional array
+ Introduced in macOS 10.15, iOS 13, tvOS 13, watchOS 6.
+
+ Note that we require that stride is always increasing, i.e. stride[i+1] >= stride[i].
+ As such, the formulae given below for the location of an element uniquely determine what each stride value shuold be
+ for a given memory layout.
+
+ if stride[k] is 0, it's replaced by the default value corresponding to contiguous memory. If size[k] corresponds to stride[k], as
+ is true for most (but not all) of the layouts below, these would be:
+ stride[k] = 1 for k = 0
+ stride[k] = size[k-1] * stride[k-1] for k > 0
+
+ @constant BNNSDataLayoutVector
+ One-dimensional vector.
+ size[0] is the dimension of the vector. Value (i) is at index i * stride[0]
+
+ @constant BNNSDataLayoutRowMajorMatrix
+ Two-dimensional matrix. Value (row, col) is at index col * stride[0] + row * stride[1]
+ size[0] is the number of columns.
+ size[1] is the number of rows.
+
+ @constant BNNSDataLayoutColumnMajorMatrix
+ Two-dimensional matrix. Value (row, col) is at index row * stride[0] + col * stride[1]
+ size[0] is the number of rows.
+ size[1] is the number of columns.
+
+ @constant BNNSDataLayoutImageCHW
+ Three-dimensional image stack. Value (x,y,channel) is at index x * stride[0] + y * stride[1] + channel * stride[2]
+ size[0] is the image width (pixels).
+ size[1] is the image height (pixels).
+ size[2] is the number of channels.
+
+ @constant BNNSDataLayoutConvolutionWeightsOIHW
+ Four-dimensional array of convolution weights.
+ Value (kx,ky,InChannel,OutChannel) is at index kx * stride[0] + ky * stride[1] + InChannel * stride[2] + OutChannel * stride[3]
+ size[0] is the convolution kernel width (pixels).
+ size[1] is the convolution kernel height (pixels).
+ size[2] is the number of input channels.
+ size[3] is the number of output channels.
+
+ @constant BNNSDataLayoutConvolutionWeightsOIHrWr
+ Four-dimensional array of rotated convolution weights.
+ Value (kx,ky,InChannel,OutChannel) is at index (kw - 1 - kx) * stride[0] + (kh - 1 - ky) * stride[1] +  InChannel * stride[2] + OutChannel * stride[3]
+ size[0] is the convolution kernel width (pixels).
+ size[1] is the convolution kernel height (pixels).
+ size[2] is the number of input channels.
+ size[3] is the number of output channels.
+ kw is size[0] and kx is between 0 to kw-1.
+ kh is size[1] and ky is between 0 to kh-1.
+
+ @constant BNNSDataLayoutConvolutionWeightsIOHrWr
+ Four-dimensional array of rotated convolution weights.
+ Value (kx,ky,InChannel,OutChannel) is at index (kw - 1 - kx) * stride[0] + (kh - 1 - ky) * stride[1] + OutChannel * stride[2] + InChannel * stride[3]
+ size[0] is the convolution kernel width (pixels).
+ size[1] is the convolution kernel height (pixels).
+ size[2] is the number of output channels.
+ size[3] is the number of input channels.
+ kw is size[0] and kx is between 0 to kw-1.
+ kh is size[1] and ky is between 0 to kh-1.
+
+ @constant BNNSDataLayoutConvolutionWeightsOIHW_Pack32
+ Four-dimensional array of packed convolution weights with 32 output channel packing and 128 Byte array address alignment.
+
+ A value position in the packed array can be determined in the following way:
+ kernel_width is the kernel width
+ kernel_height is the kernel height
+ input_channels is the number of input channels
+ output_channels is the number of output channels
+ OutChannelGroup = OutChannel/32
+ OutChannelPositionInGroup = OutChannel%32
+ Value (kx,ky,InChannel,OutChannel) is at index OutChannelPositionInGroup + kw * 32 + ky * kernel_width * 32 + InChannel * kernel_height * kernel_width * 32 + OutChannelGroup * input_channels * kernel_height * kernel_width * 32
+
+ The inner most output channel packing must alway have a size of 32 elements, even in the last OutChannelGroup where number of output channels may be less than 32.
+ The minimal weight array size in bytes is: 32*kernel_width*kernel_height*input_channels*((output_channels+31)/32)*(weight element size in bytes)
+ Failing to allocate the minimal weight array size may result in runtime error.
+ size and stride structures must match BNNSDataLayoutConvolutionWeightsOIYX layout.
+ memory layout must be contiguous, such that stride[0] is either 1 or 0.
+
+ @constant BNNSDataLayout2DLastMajor
+ Two-dimensional matrix. Value (i, j) is at index i * stride[0] + j * stride[1]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ (This is the BLAS/LAPACK column major equivalent - this layout matches BNNSDataLayoutColumnMajorMatrix)
+
+ @constant BNNSDataLayout2DFirstMajor
+ Two-dimensional matrix. Value (i, j) is at index j * stride[0] + i * stride[1]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ (This is the BLAS/LAPACK row major equivalent - note that BNNSDataLayoutRowMajorMatrix uses different ordering of size[])
+
+ @constant BNNSDataLayout3DLastMajor
+ Three-dimensional tensor. Value (i, j, k) is at index i * stride[0] + j * stride[1] + k * stride[2]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+
+ @constant BNNSDataLayout3DFirstMajor
+ Three-dimensional tensor. Value (i, j, k) is at index k * stride[0] + j * stride[1] + i * stride[2]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+
+ @constant BNNSDataLayout4DLastMajor
+ Four-dimensional tensor. Value (i, j, k, l) is at index i * stride[0] + j * stride[1] +
+     k * stride[2] + l * stride[3]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+ size[3] is the size of the fourth dimension (l).
+
+ @constant BNNSDataLayout4DFirstMajor
+ Four-dimensional tensor. Value (i, j, k, l) is at index l * stride[0] + k * stride[1] +
+     j * stride[2] + i * stride[3]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+ size[3] is the size of the fourth dimension (l).
+
+ @constant BNNSDataLayout5DLastMajor
+ Five-dimensional tensor. Value (i, j, k, l, m) is at index i * stride[0] + j * stride[1] +
+     k * stride[2] + l * stride[3] + m * stride[4]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+ size[3] is the size of the fourth dimension (l).
+ size[4] is the size of the fifth dimension (m).
+
+ @constant BNNSDataLayout5DFirstMajor
+ Five-dimensional tensor. Value (i, j, k, l, m) is at index m * stride[0] + l * stride[1] +
+     k * stride[2] + j * stride[3] + i * stride[4]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+ size[3] is the size of the fourth dimension (l).
+ size[4] is the size of the fifth dimension (m).
+
+ @constant BNNSDataLayout6DLastMajor
+ Six-dimensional tensor. Value (i, j, k, l, m, n) is at index i * stride[0] + j * stride[1] +
+     k * stride[2] + l * stride[3] + m * stride[4] + n * stride[5]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+ size[3] is the size of the fourth dimension (l).
+ size[4] is the size of the fifth dimension (m).
+ size[5] is the size of the sixth dimension (n).
+
+ @constant BNNSDataLayout6DFirstMajor
+ Six-dimensional tensor. Value (i, j, k, l, m, n) is at index n * stride[0] + m * stride[1] +
+     l * stride[2] + k * stride[3] + j * stride[4] + i * stride[5]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+ size[3] is the size of the fourth dimension (l).
+ size[4] is the size of the fifth dimension (m).
+ size[5] is the size of the sixth dimension (n).
+
+ @constant BNNSDataLayout7DLastMajor
+ Seven-dimensional tensor. Value (i, j, k, l, m, n, o) is at index i * stride[0] + j * stride[1] +
+     k * stride[2] + l * stride[3] + m * stride[4] + n * stride[5] + o * stride[6]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+ size[3] is the size of the fourth dimension (l).
+ size[4] is the size of the fifth dimension (m).
+ size[5] is the size of the sixth dimension (n).
+ size[6] is the size of the seventh dimension (o).
+
+ @constant BNNSDataLayout7DFirstMajor
+ Seven-dimensional tensor. Value (i, j, k, l, m, n, o) is at index o * stride[0] + n * stride[1] +
+     m * stride[2] + l * stride[3] + k * stride[4] + j * stride[5] + i * stride[6]
+ size[0] is the size of the first dimension (i).
+ size[1] is the size of the second dimension (j).
+ size[2] is the size of the third dimension (k).
+ size[3] is the size of the fourth dimension (l).
+ size[4] is the size of the fifth dimension (m).
+ size[5] is the size of the sixth dimension (n).
+ size[6] is the size of the seventh dimension (o).
+
+ @constant BNNSDataLayout8DLastMajor
+ Eight-dimensional tensor. Value (i, j, k, l, m, n, o, p) is at index
+     i * stride[0] + j * stride[1] + k * stride[2] + l * stride[3] +
+     m * stride[4] + n * stride[5] + o * stride[6] + p * stride[7]
+ size[0] is the size of the first   dimension (i).
+ size[1] is the size of the second  dimension (j).
+ size[2] is the size of the third   dimension (k).
+ size[3] is the size of the fourth  dimension (l).
+ size[4] is the size of the fifth   dimension (m).
+ size[5] is the size of the sixth   dimension (n).
+ size[6] is the size of the seventh dimension (o).
+ size[7] is the size of the eighth  dimension (p).
+
+ @constant BNNSDataLayout8DFirstMajor
+ Eight-dimensional tensor. Value (i, j, k, l, m, n, o, p) is at index
+     p * stride[0] + o * stride[1] + n * stride[2] + m * stride[3] +
+     l * stride[4] + k * stride[5] + j * stride[6] + i * stride[7]
+ size[0] is the size of the first   dimension (i).
+ size[1] is the size of the second  dimension (j).
+ size[2] is the size of the third   dimension (k).
+ size[3] is the size of the fourth  dimension (l).
+ size[4] is the size of the fifth   dimension (m).
+ size[5] is the size of the sixth   dimension (n).
+ size[6] is the size of the seventh dimension (o).
+ size[7] is the size of the eighth  dimension (p).
+
+ */
+BNNS_ENUM(BNNSDataLayout, uint32_t,
+
+  // 1-dimensional layouts (are identical and only included for ease of use and consistent numbering)
+  BNNSDataLayoutVector                         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x10000,
+  BNNSDataLayout1DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x18000,
+  BNNSDataLayout1DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x18001,
+
+  // 2-dimensional layouts
+  BNNSDataLayoutRowMajorMatrix                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x20000,
+  BNNSDataLayoutColumnMajorMatrix              __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x20001,
+  BNNSDataLayout2DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x28000,
+  BNNSDataLayout2DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x28001,
+
+  // 3-dimensional layouts
+  BNNSDataLayoutImageCHW                       __API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) = 0x30000,
+  BNNSDataLayout3DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x38000,
+  BNNSDataLayout3DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x38001,
+
+  // 4-dimensional layouts
+  BNNSDataLayoutConvolutionWeightsOIHW         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40000,
+  BNNSDataLayoutConvolutionWeightsOIHrWr       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40001,
+  BNNSDataLayoutConvolutionWeightsIOHrWr       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40002,
+  BNNSDataLayoutConvolutionWeightsOIHW_Pack32  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40010,
+  BNNSDataLayout4DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x48000,
+  BNNSDataLayout4DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x48001,
+
+  // 5-dimensional layouts
+  BNNSDataLayout5DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x58000,
+  BNNSDataLayout5DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x58001,
+
+  // 6-dimensional layouts
+  BNNSDataLayout6DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x68000,
+  BNNSDataLayout6DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x68001,
+
+  // 7-dimensional layouts
+  BNNSDataLayout7DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x78000,
+  BNNSDataLayout7DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x78001,
+
+  // 8-dimensional layouts
+  BNNSDataLayout8DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x88000,
+  BNNSDataLayout8DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x88001,
+);
+
+/*! @abstract Interpolation methods for resize.
+ *
+ * @constant BNNSInterpolationMethodNearest - Use nearest neighbor interpolation, suitable for any number of interpolation dimensions.
+ * @constant BNNSInterpolationMethodLinear - Use linear or bilinear interpolation depending on number of resized dimensions. Requires that we are interpolating in at most two dimensions.
+ */
+BNNS_ENUM(BNNSInterpolationMethod, uint32_t,
+
+          BNNSInterpolationMethodNearest  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSInterpolationMethodLinear   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          );
+
+/*! @abstract padding modes for padding.
+ *
+ * @constant BNNSPaddingModeConstant    - padded area is filled with constant value specified by the user
+ * @constant BNNSPaddingModeReflect       - padded area is filled up so that the padded area and the adjacent area with input data form an odd-symmetric pattern:  x x  A B C ->  C B A  B C
+ * @constant BNNSPaddingModeSymmetric - padded area is filled up so that the padded area and the adjacent area with input data form an even-symmetric pattern: x x A B -> B A A B
+*/
+BNNS_ENUM(BNNSPaddingMode, uint32_t,
+    BNNSPaddingModeConstant   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+    BNNSPaddingModeReflect    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+    BNNSPaddingModeSymmetric  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+);
+
+/*!
+
+@abstract Relational layer operation type
+
+@constant BNNSRelationalOperatorEqual
+Perform element-by-element comparison of A == B
+
+@constant BNNSRelationalOperatorLess
+Perform element-by-element comparison of A < B
+
+@constant BNNSRelationalOperatorLessEqual
+Perform element-by-element comparison of A <= B
+
+@constant BNNSRelationalOperatorGreater
+Perform element-by-element comparison of A > B
+
+@constant BNNSRelationalOperatorGreaterEqual
+Perform element-by-element comparison of A >= B
+
+@constant BNNSRelationalOperatorNotEqual
+Perform element-by-element comparison of A != B
+
+@constant BNNSRelationalOperatorLogicalAND
+Perform element-by-element A && B
+
+@constant BNNSRelationalOperatorLogicalOR
+Perform element-by-element A || B
+
+@constant BNNSRelationalOperatorLogicalNOT
+Perform element-by-element  !A
+
+@constant BNNSRelationalOperatorLogicalNAND
+Perform element-by-element !(A && B)
+
+@constant BNNSRelationalOperatorLogicalNOR
+Perform element-by-element !(A || B)
+
+@constant BNNSRelationalOperatorLogicalXOR
+Perform element-by-element A ^ B
+
+*/
+BNNS_ENUM(BNNSRelationalOperator, uint32_t,
+    BNNSRelationalOperatorEqual         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  0,
+    BNNSRelationalOperatorLess          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  1,
+    BNNSRelationalOperatorLessEqual     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  2,
+    BNNSRelationalOperatorGreater       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  3,
+    BNNSRelationalOperatorGreaterEqual  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  4,
+    BNNSRelationalOperatorNotEqual      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  5,
+    BNNSRelationalOperatorLogicalAND    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  6,
+    BNNSRelationalOperatorLogicalOR     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  7,
+    BNNSRelationalOperatorLogicalNOT    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  8,
+    BNNSRelationalOperatorLogicalNAND   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  9,
+    BNNSRelationalOperatorLogicalNOR    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
+    BNNSRelationalOperatorLogicalXOR    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
+);
+
+/*! @abstract Pointer extraction specifiers
+ *
+ *  @discussion
+ *  These enums are passed to BNNSGetPointer() to specify what pointer should be returned.
+ *
+ *  @constant BNNSPointerSpecifierAlpha - alpha parameter associated with layer (supported by: activation)
+ *  @constant BNNSPointerSpecifierBeta - beta parameter associated with layer (supported by: activation)
+ */
+BNNS_ENUM(BNNSPointerSpecifier, uint32_t,
+
+          BNNSPointerSpecifierAlpha  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSPointerSpecifierBeta   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1
+          );
+
+/*! @abstract Flags to control behaviors on BNNSNDArrayDescriptors
+ *
+ *  @constant BNNSNDArrayFlagBackpropSet - During back propogation, the elements of this ndarray are overwritten by the jacobian.
+ *            If the NDArray does not represent a backpropgation gradient calculated by the function, this variable is ignored (i.e. this will typically
+ *            only be used for output variables with names ending _delta).
+ *  @constant BNNSNDArrayFlagBackpropAccumulate - During back propogation, the value of the jacobian is added to the elements of this ndarray
+ *            (i.e. if the value is input_delta on entry to the function and dL/dx is the jacobian, then on exit it will be input_delta + dL/dx).
+ *            If the NDArray does not represent a backpropgation gradient calculated by the function, this variable is ignored (i.e. this will typically
+ *            only be used for output variables with names ending _delta).
+ */
+BNNS_ENUM(BNNSNDArrayFlags, uint32_t,
+
+          BNNSNDArrayFlagBackpropSet          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSNDArrayFlagBackpropAccumulate   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          );
+
+#if !__has_include( <Availability.h> )
+#undef __API_AVAILABLE
+#undef __API_DEPRECATED_WITH_REPLACEMENT
+#undef __API_AVAILABLE
+#endif
+
+#undef BNNS_ENUM // remove local defintion of BNNS_ENUM
+
+#endif /* __BNNS_CONSTANTS_HEADER__ */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_structures.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_structures.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_structures.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_structures.h	2020-06-09 02:52:30.000000000 -0400
@@ -0,0 +1,1545 @@
+//
+//  bnns_structures.h
+//  BasicNeuralNetworkSubroutines
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#ifndef __BNNS_STRUCTURES_HEADER__
+#define __BNNS_STRUCTURES_HEADER__
+
+#include <stddef.h>
+#include <stdint.h>
+#include <stdbool.h>
+#include "bnns_constants.h"
+
+#if __has_include( <Availability.h> )
+# include <Availability.h>
+#else
+# define __API_DEPRECATED_WITH_REPLACEMENT(...)
+# define __API_DEPRECATED(...)
+#endif
+
+#if __has_feature(assume_nonnull)
+  _Pragma("clang assume_nonnull begin")
+#else
+# define _Null_unspecified
+# define _Nullable
+# define _Nonnull
+#endif
+
+#pragma mark - User-provided memory functions
+
+/*!
+
+@abstract Type for user-provided memory allocation function
+
+@discussion Should conform to posix_memalign(), and must be compatible with the memory deallocation function.
+
+@param memptr Pointer to a <tt>(void *)</tt> receiving the address of the allocated memory.
+@param alignment Requested alignment, must be a power of 2, and at least <tt>sizeof(void *)</tt>.
+@param size Number of bytes to allocate.
+
+@return 0 on success, or an error value on failure.
+
+*/
+typedef int (*BNNSAlloc)(void * _Nullable * _Nullable memptr, size_t alignment, size_t size);
+
+/*!
+
+ @abstract Type for user-provided memory deallocation function
+
+ @discussion Should conform to free(), and must be compatible with the memory allocation function.
+
+ @param ptr Address of the block to release.
+
+ */
+typedef void (*BNNSFree)(void * _Null_unspecified ptr);
+
+#pragma mark - Data formats
+
+/*!
+
+ @abstract Common activation function parameters
+
+ @field function Activation function
+ @field alpha Parameter to the activation function
+ @field beta Parameter to the activation function
+
+ @field iscale Scale for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @field ioffset Offset for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @field ishift Shift for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+
+ @field iscale_per_channel Scale per channel for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @field ioffset_per_channel Offset per channel for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+ @field ishift_per_channel Shift per channel for integer functions (macOS 10.13, iOS 11, tvOS 11, watchOS 4)
+
+*/
+typedef struct {
+
+  BNNSActivationFunction function;
+  float alpha;
+  float beta;
+
+  // The following fields are available in macOS 10.13, iOS 11, tvOS 11, watchOS 4
+
+  int32_t iscale;
+  int32_t ioffset;
+  int32_t ishift;
+
+  const int32_t * _Nullable iscale_per_channel;
+  const int32_t * _Nullable ioffset_per_channel;
+  const int32_t * _Nullable ishift_per_channel;
+
+} BNNSActivation;
+
+#define BNNS_MAX_TENSOR_DIMENSION 8
+
+/*!
+
+ @abstract Generic N-dimensional array
+
+ @discussion This type  is used to represent an N-dimensional array of values (N=1,2,3,4).
+ The nature and dimension of the data is determined by the layout field.
+ Introduced in macOS 10.15, iOS 13, tvOS 13, watchOS 6.
+
+ @field flags is used to control some behaviors of the NDArray
+ @field layout defines the dimension (n) of the array, and how data is stored
+ @field size is the number of values in each dimension; only the first n values are used
+ @field stride is the increment (in values) between a value and the next in each dimension; only the first n values are used
+        A stride value of 0 is interpreted to mean that values are contiguous in this axis (i.e. is treated as stride[i] = size[i-1]*stride[i-1],
+        or stride[0] = 1 for the first dimension).
+
+ @field data points to the data; can be NULL
+ @field data_type defines the size and type of the values stored in data
+
+ @field table_data points to the lookup table; used only when data_type is Indexed<N>
+ @field table_data_type defines the size and type of the values stored in table_data; used only when data_type is Indexed<K>
+
+ @field data_scale is used in the conversion of integer values to floating point; used only when data_type is Int<K> or UInt<K>
+ @field data_bias is used in the conversion of integer values to floating point; used only when data_type is Int<K> or UInt<K>
+
+ */
+typedef struct {
+
+  BNNSNDArrayFlags flags;
+  BNNSDataLayout layout;
+
+  size_t size[BNNS_MAX_TENSOR_DIMENSION];
+  size_t stride[BNNS_MAX_TENSOR_DIMENSION];
+
+  void * _Nullable data;
+  BNNSDataType data_type;
+
+  void * _Nullable table_data;
+  BNNSDataType table_data_type;
+
+  float data_scale;
+  float data_bias;
+
+} BNNSNDArrayDescriptor;
+
+#pragma mark - Sub Layers Parameters
+
+/*!
+ @abstract LSTM Gate Layer Descriptor
+ @discussion
+ gate layer is a building block of LSTM layers
+ example of float output
+ in - 1D array of iw_desc.size[0] elements
+ hidden - 1D array of hw_desc.size[0] elements
+ cell - 1D array of cw_desc.size[0] elements
+ out - 1D array of iw_desc.size[1] elements
+ input_weights - 2D arrary of iw_desc.size[1] X iw_desc.size[0]  elements (iw_desc.data points to data)
+ hidden_weights - 2D arrary of hw_desc.size[1] X hw_desc.size[0]  elements (hw_desc.data points to data)
+ cell_weights - 2D arrary of cw_desc.size[1] X cw_desc.size[0]  elements (cw_desc.data points to data)
+ for (size_t o = 0; o < iw_desc.size[1]; o++)
+ {
+  float res = bias[o]; // init with bias value
+  for (size_t i = 0; i < iw_desc.size[0]; i++) // matrix vector multiply
+   res += input[i] * input_weights[o][i];
+  for (size_t i = 0; i < hw_desc.size[0]; i++) // matrix vector multiply
+   res += hidden[i] * hidden_weights[o][i];
+  for (size_t i = 0; i < cw_desc.size[0]; i++) // matrix vector multiply
+   res += cell[i] * cell_weights[o][i];
+  out[i] = activation.func(res); // apply activation function
+ }
+
+ - num_directions == 1 for unidirectional and 2 for bidirectional
+ @field iw_desc input weights descriptor , weights are ordered as [num_layers][num_directions][hidden_size][input_size] (C style multi array notation)
+        - iw_desc is duplicated for the case where num_layers > 1 && input_size != hidden_size
+ @field hw_desc hidden weights descriptor , weights are ordered as [num_layers][num_directions][hidden_size][hidden_size] (C style multi array notation)
+ @field cw_desc cell weights descriptor, weights are ordered as [num_layers][num_directions][hidden_size][hidden_size] (C style multi array notation)
+ @field b_desc bias descriptor, bias is ordered as [num_layers][num_directions][hidden_size] (C style multi array notation)
+ @field activation activation function
+ */
+typedef struct {
+  BNNSNDArrayDescriptor iw_desc[2];
+  BNNSNDArrayDescriptor hw_desc;
+  BNNSNDArrayDescriptor cw_desc;
+  BNNSNDArrayDescriptor b_desc;
+  BNNSActivation activation;
+} BNNSLSTMGateDescriptor;
+
+/*!
+ @abstract contains NDarrat descriptors for inputs and outputs of LSTM
+ @field data_desc - input / output
+ @field hidden_desc - hidden input / output
+ @field cell_state_desc - cell state input / output
+*/
+typedef struct {
+  BNNSNDArrayDescriptor data_desc;
+  BNNSNDArrayDescriptor hidden_desc;
+  BNNSNDArrayDescriptor cell_state_desc;
+} BNNSLSTMDataDescriptor;
+
+/*!
+ @abstract Arithmetic struct that hold 1 input and an output descriptor
+ @discussion
+ @field in input descriptor
+ @field in_type input descriptor type
+ @field out output descriptor
+ @field out_type output descriptor type
+
+ */
+typedef struct {
+  BNNSNDArrayDescriptor in;
+  BNNSDescriptorType in_type;
+  BNNSNDArrayDescriptor out;
+  BNNSDescriptorType out_type;
+} BNNSArithmeticUnary;
+
+/*!
+ @abstract Arithmetic struct that holds 2 input descriptors and an output descriptor
+ @discussion
+ @field in1 input1 descriptor
+ @field in1_type  input1 descriptor type
+ @field in2 descriptor
+ @field in2_type input2 descriptor type
+ @field out output descriptor
+ @field out_type output descriptor type
+
+ */
+typedef struct {
+  BNNSNDArrayDescriptor in1;
+  BNNSDescriptorType in1_type;
+  BNNSNDArrayDescriptor in2;
+  BNNSDescriptorType in2_type;
+  BNNSNDArrayDescriptor out;
+  BNNSDescriptorType out_type;
+} BNNSArithmeticBinary;
+
+/*! @abstract Multihead Attention Projection Parameters
+ *
+ *  @description
+ *  Each of the Query, Key and Value inputs and the output get their own version of this struct.
+ *  In the backpropagation call, the _delta output reuses this structure to hold partial differentials.
+ *  See BNNSLayerParametersMultiheadAttention for a full description of the layer.
+ *
+ *  @seealso BNNSLayerParametersMultiheadAttention
+ *
+ *  @field target_desc Descriptor of the main target of the operation - either an input (i.e. query, key or value) or an output (output)
+ *  @field weights The weights to be used by the initial projection (i.e. Wᴷ)
+ *  @field bias The bias to be used by the initial projection (i.e. pᴷ). If no bias is required, set bias.data = NULL.
+ */
+typedef struct {
+  BNNSNDArrayDescriptor target_desc;
+  BNNSNDArrayDescriptor weights;
+  BNNSNDArrayDescriptor bias;
+} BNNSMHAProjectionParameters;
+
+#pragma mark - Layer parameters
+
+/*!
+
+ @abstract Convolution parameters
+
+ @discussion
+ The convolution product Output = Weights &times; Input is defined as follows.  Pixel <tt>Output(o,x,y)</tt> of the output image stack receives:
+ <br><tt>Output(o,x,y) = &sum;<sub>i,kx,ky</sub> Weight(o,i,kx,ky) * Input(i,x_stride * x + kx,y_stride * y + ky)</tt> with
+ <tt>kx=0..k_width-1</tt>, <tt>ky=0..k_height-1</tt>,
+ <tt>i=0..in_channels-1</tt>, <tt>o=0..out_channels-1</tt>,
+ <tt>x=0..out_width-1</tt>, <tt>y=0..out_height-1</tt>.
+
+ After the convolution is applied, the output is updated with bias and/or activation function as follows:
+ <br><tt>Output(o,x,y) = ActivationFunction( Bias(o) + Output(o,x,y) )</tt>.
+
+ Dimensions must satisfy:
+ <br><tt>in_width + 2 * x_padding = x_stride * ( out_width - 1 ) + k_width</tt>, and <tt>in_height + 2 * y_padding = y_stride * ( out_height - 1 ) + k_height</tt>.
+ <br>A common use case is <tt>x_stride=y_stride=1</tt>, and <tt>x_padding=y_padding=0</tt>. In that case, <tt>in_width = out_width + k_width - 1</tt>, and <tt>in_height = out_height + k_height - 1</tt>.
+
+ Padding is a border of 0 values virtually added to the input image.
+
+ Coefficient <tt>Weight(o,i,kx,ky)</tt> for output image <tt>o=0..out_channels-1</tt>, input image <tt>i=0..in_channels-1</tt>, and kernel point (kx,ky) is
+ stored in <tt>weights[kx + k_width * (ky + k_height * (i + in_channels * o))]</tt>, where
+ the convolution kernel dimensions are <tt>k_width,k_height</tt>.
+
+ @field bias Layer bias, <tt>out_channels</tt> values, one for each output channel
+ @field activation Layer activation function
+ @field weights_layout option to choose a different layout in memory for the weights Matrix
+ @field x_stride width increment in the input image
+ @field y_stride height increment in the input image
+ @field x_dilation_stride width increment in the input image while convolving with the kernel. ignored if x_dilation_stride<=1.
+ @field y_dilation_stride height increment in the input image while convolving with the kernel. ignored if y_dilation_stride<=1.
+ @field x_padding width padding, virtual 0 values added to the left and right of each channel of the input stack
+ @field y_padding height padding, virtual 0 values added to the top and bottom of each channel of the input stack
+ @field groups convolution group size, ignored if groups <= 1.
+ - if groups > 1:
+ - input, output, weights and bias will be used for a set of convolutions.
+ - input and output channels must be divisible by groups.
+ - weight layout must be BNNSDataLayoutConvolutionWeightsOIHW
+ - weights descriptor size[2] = in_channels/groups and weights descriptor size[3]=output channels, such that for each consecutive convolutions i and i+1 in the group, convolution i weights and convolution i+1 weights are separated by total_weights_size/groups elements
+ - when calling apply forward and backward functions, in_stride, out_stride and gradient strides should be the strides for the entire convolution group.
+ - not supported in transposed convolution.
+ @field pad left, right, up, down zero padding. used for asymmetric padding.
+ - ignored if pad is all 0, or if x_padding>0 or y_padding>0.
+ - left,up are adjucent to image position 0,0.
+ - not supported in transposed convolution.
+ */
+typedef struct {
+
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor w_desc;
+  BNNSNDArrayDescriptor o_desc;
+
+  BNNSNDArrayDescriptor bias;
+  BNNSActivation activation;
+
+  size_t x_stride;
+  size_t y_stride;
+  size_t x_dilation_stride;
+  size_t y_dilation_stride;
+  size_t x_padding;
+  size_t y_padding;
+  size_t groups;
+  size_t pad[4];
+} BNNSLayerParametersConvolution;
+
+/*!
+
+ @abstract Fully connected layer parameters
+
+ @discussion
+ The output of a fully connected layer is the result of a matrix-vector product.
+ The output vector is defined by <tt>Output(o) = &sum;<sub>i</sub> Weight(o,i) * Input(i)</tt> for <tt>i=0..in_size-1</tt>, <tt>o=0..out_size-1</tt>.
+
+ Coefficient <tt>Weight(o,i)</tt> is stored in <tt>weights[i + o * in_size]</tt>.
+
+ After the matrix product, the output is updated with bias and/or activation function as follows:
+ <br><tt>Output(o) = ActivationFunction( Bias(o) + Output(o) )</tt>.
+
+ @field i_desc descriptor of input vector
+ @field w_desc weights Matrix coefficients, <tt>in_size * out_size</tt> values, with the layout described in the discussion
+ @field o_desc descriptor of output vector
+
+ @field bias Layer bias, <tt>out_size</tt> values, one for each output component
+ @field activation Layer activation function
+
+ */
+typedef struct {
+
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor w_desc;
+  BNNSNDArrayDescriptor o_desc;
+
+  BNNSNDArrayDescriptor bias;
+  BNNSActivation activation;
+
+} BNNSLayerParametersFullyConnected;
+
+/*!
+
+ @abstract Pooling layer parameters
+
+ @discussion
+ The pooling is defined as follows.  Pixel <tt>Output(o,x,y)</tt> of the output image stack receives:
+ <br><tt>Output(o,x,y) = PoolingFunction( Input(o,x_stride * x + kx * x_dilation_stride, y_stride * y + ky * y_dilation_stride) )</tt> with <tt>kx=0..k_width-1</tt>, <tt>ky=0..k_height-1</tt>,
+ <tt>o=0..out_channels-1</tt>, <tt>x=0..out_width-1</tt>, <tt>y=0..out_height-1</tt>.
+
+ After the pooling is applied, the output is updated with bias and/or activation function as follows:
+ <br><tt>Output(o,x,y) = ActivationFunction( Bias(o) + Output(o,x,y) )</tt>.
+
+ Dimensions must satisfy:
+ <br><tt>in_width + 2 * x_padding >= x_stride * (out_width - 1) + 1</tt>,
+ <br><tt>iin_height + 2 * y_padding >= p->y_stride * (o->height - 1) + 1</tt>.
+
+ Padding is a border of 0 values virtually added to the input image.
+
+ @field bias Layer bias, <tt>out_channels</tt> values
+ @field activation Layer activation function
+
+ @field pooling_function Selects the pooling function to apply to each sample
+
+ @field x_stride width increment in the input image
+ @field y_stride height increment in the input image
+ @field x_dilation_stride width increment in the input image while convolving with the kernel
+ @field y_dilation_stride height increment in the input image while convolving with the kernel
+ @field x_padding width padding, virtual 0 values added to the left and right of each channel of the input stack
+ @field y_padding height padding, virtual 0 values added to the top and bottom of each channel of the input stack
+ @field pad left, right, up, down padding. used for asymmetric padding
+ - ignored if pad is all 0, or if x_padding>0 or y_padding>0.
+ - left,up are adjucent to image position 0,0.
+ */
+typedef struct {
+
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor o_desc;
+
+  BNNSNDArrayDescriptor bias;
+  BNNSActivation activation;
+
+  BNNSPoolingFunction pooling_function;
+
+  size_t k_width;
+  size_t k_height;
+  size_t x_stride;
+  size_t y_stride;
+  size_t x_dilation_stride;
+  size_t y_dilation_stride;
+  size_t x_padding;
+  size_t y_padding;
+  size_t pad[4];
+} BNNSLayerParametersPooling;
+
+/*!
+
+ @abstract Activation/Conversion layer parameters
+
+ @discussion
+ The output of a activation layer is the result of applying activation operation on input data
+ Also supports conversion of data types when activation.function ==  BNNSActivationFunctionIdentity
+ and i_desc.data_type != o_desc.data_type
+
+ @field i_desc descriptor of input
+ @field o_desc descriptor of output
+ @field activation Layer activation function
+ @field axis_flags Flags indicating axes on which to conduct certain activation functions applications (e.g. softmax).
+        A value of 0 is interpreted to mean the axis corresponding to i_desc.size[0].
+
+ */
+typedef struct {
+
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor o_desc;
+
+  BNNSActivation activation;
+  uint32_t axis_flags;
+
+} BNNSLayerParametersActivation;
+
+/*!
+@abstract Loss layer parameters (basic version)
+@discussion
+If loss function is SoftmaxCrossEntropy, use BNNSLayerParametersLossSoftmaxCrossEntropy instead of this structure.
+If loss function is SigmoidCrossEntropy, use BNNSLayerParametersLossSigmoidCrossEntropy instead of this structure.
+If loss function is Huber, use BNNSLayerParametersLossHuber instead of this structure.
+If loss function is Yolo, use BNNSLayerParametersLossYolo instead of this structure.
+
+compute loss according to loss function and its parameters and reduce loss according to reduction
+
+@field i_desc descriptor of input
+@field o_desc descriptor of output
+@field function Loss function
+       If SoftmaxCrossEntropy, SigmoidCrossEntropy, Huber or Yolo loss is required, use the specific structures for those loss functions.
+@field reduction loss reduction function to be used.
+*/
+typedef struct {
+  BNNSLossFunction function;
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor o_desc;
+  BNNSLossReductionFunction reduction;
+} BNNSLayerParametersLossBase;
+
+/*!
+ @abstract Loss layer parameters (Softmax Cross Entropy version)
+ @discussion
+ compute loss according to loss function and its parameters and reduce loss according to reduction
+
+ @field i_desc descriptor of input
+ @field o_desc descriptor of output
+ @field function Loss function
+ @field reduction loss reduction function to be used.
+ @field label_smooth smooth n labels. smoothing may not be supported for all loss functions.
+        smoothed_labels[i] = labels[i]*(1-label_smooth) + label_smooth/n
+ */
+typedef struct {
+    // Fields layout compatible with BNNSLayerParametersLoseBase
+    BNNSLossFunction function;
+    BNNSNDArrayDescriptor i_desc;
+    BNNSNDArrayDescriptor o_desc;
+    BNNSLossReductionFunction reduction;
+
+    // Fields specific to Softmax Cross Entropy
+    float label_smooth;
+} BNNSLayerParametersLossSoftmaxCrossEntropy;
+
+/*!
+ @abstract Loss layer parameters (Sigmoid Cross Entropy version)
+ @discussion
+ compute loss according to loss function and its parameters and reduce loss according to reduction
+
+ @field i_desc descriptor of input
+ @field o_desc descriptor of output
+ @field function Loss function
+ @field reduction loss reduction function to be used.
+ @field label_smooth smooth n labels. smoothing may not be supported for all loss functions.
+        smoothed_labels[i] = labels[i]*(1-label_smooth) + label_smooth/2
+ */
+typedef struct {
+    // Fields layout compatible with BNNSLayerParametersLoseBase
+    BNNSLossFunction function;
+    BNNSNDArrayDescriptor i_desc;
+    BNNSNDArrayDescriptor o_desc;
+    BNNSLossReductionFunction reduction;
+
+    // Fields specific to Softmax Cross Entropy
+    float label_smooth;
+} BNNSLayerParametersLossSigmoidCrossEntropy;
+
+/*!
+ @abstract Loss layer parameters (Huber version)
+ @discussion
+ compute loss according to loss function and its parameters and reduce loss according to reduction
+
+ @field i_desc descriptor of input
+ @field o_desc descriptor of output
+ @field function Loss function
+ @field reduction loss reduction function to be used.
+ @field huber_delta huber delta
+ */
+typedef struct {
+    // Fields layout compatible with BNNSLayerParametersLoseBase
+    BNNSLossFunction function;
+    BNNSNDArrayDescriptor i_desc;
+    BNNSNDArrayDescriptor o_desc;
+    BNNSLossReductionFunction reduction;
+
+    // Fields specific to Huber Loss
+    float huber_delta;
+} BNNSLayerParametersLossHuber;
+
+/*!
+ @abstract Loss layer parameters (YoLo version)
+ @discussion
+ compute loss according to loss function and its parameters and reduce loss according to reduction
+ Yolo loss input and ground truth labels data layout expected to be (batch size)x(grid height)x(grid width)x(anchors)x(x,y,w,h,confidence,classes)
+
+ @field i_desc descriptor of input
+ @field o_desc descriptor of output
+ @field function Loss function
+ @field reduction loss reduction function to be used.
+ - reduction must be BNNSLossReductionSum for loss function BNNSLossFunctionYolo
+ @field huber_delta huber delta
+ - ignored if loss function is not huber or yolo
+ - for yolo loss, huber is used for w,h loss. yolo loss huber delta is assumed to be 1 if set to 0
+ @field number_of_grid_columns number of columns in grid
+ @field number_of_grid_rows number of rows in grid
+ @field number_of_anchor_boxes number of anchor boxes in each cell
+ @field anchor_box_size anchor box size, should be 5+number of classes
+ @field rescore rescore confidence according to prediction vs. ground truth Intersection Over Union (IOU)
+ @field scale_xy x,y loss scaling factor
+ @field scale_wh w,h loss scaling factor
+ @field scale_object confidence (object) loss scaling factor
+ @field scale_no_object confidence (no object) scaling factor
+ @field scale_classification classification scaling factor
+ @field object_minimum_iou minimum iou for treating as object
+ @field object_minimum_iou maximum iou for treating as no object
+ @field anchors_data anchors data
+ -must be consecutive float array: w0,h0,w1,h1, ... w_n,h_n, where n is number_of_anchor_boxes
+ */
+typedef struct {
+    // Fields layout compatible with BNNSLayerParametersLoseBase
+    BNNSLossFunction function;
+    BNNSNDArrayDescriptor i_desc;
+    BNNSNDArrayDescriptor o_desc;
+    BNNSLossReductionFunction reduction;
+
+    // Fields specific to YoLo Loss
+    float huber_delta;
+    size_t number_of_grid_columns;
+    size_t number_of_grid_rows;
+    size_t number_of_anchor_boxes;
+    size_t anchor_box_size;
+    bool rescore;
+    float scale_xy;
+    float scale_wh;
+    float scale_object;
+    float scale_no_object;
+    float scale_classification;
+    float object_minimum_iou;
+    float no_object_maximum_iou;
+    float* anchors_data;
+} BNNSLayerParametersLossYolo;
+
+/*!
+ @abstract SGD with Momentum Optimizer Fields
+ @discussion
+ BNNSOptimizerSGDMomentumFields structure should be pointed to by OptimizerAlgFields when using an Optimizer filter with optimization function BNNSOptimizerFunctionSGDMomentum.
+ The structure will not be cached internally and must be valid when calling the optimizer apply, therefore, values such as learning_rate can be modified between optimizer filter apply calls.
+
+ The error function E = L + R(W) where L is the loss function and R(W) is the regularization term.
+ The gradient g is dE/dW = dL/dW + dR(W)/dW
+ dL/dW could be clipped using clip_gradients and scaled using gradient_scale
+ dR(W)/dW could be scaled using regularization_scale
+
+ The SGD with momentum optimizer will calculate the parameter W at time t+1 using accumulator V, gradient g, learning rate lr and momentum m according to sgd_momentum_variant.
+
+ @field learning_rate learning rate
+ @field momentum momentum. setting momentum to 0 will result in vanilla sgd, the accumulation term V will not be computed and associated scratch buffer can be NULL
+ @field gradient_scale gradient scaling factor
+ @field regularization_scale regularization scaling factor
+ @field clip_gradients clip gradient between min and max values
+ @field clip_gradients_min minimum gradient values. ignored if clip_gradients is false
+ @field clip_gradients_max maximum gradient values. ignored if clip_gradients is false
+ @field nesterov nesterov momentum update
+ @field regularization_func regularization function
+ @field sgd_momentum_variant sgd momentum variant
+
+ */
+typedef struct {
+  float learning_rate;
+  float momentum;
+  float gradient_scale;
+  float regularization_scale;
+  bool clip_gradients;
+  float clip_gradients_min;
+  float clip_gradients_max;
+  bool nesterov;
+  BNNSOptimizerRegularizationFunction regularization_func;
+  BNNSOptimizerSGDMomentumVariant sgd_momentum_variant;
+} BNNSOptimizerSGDMomentumFields;
+
+/*!
+ @abstract Adam Fields
+ @discussion
+ BNNSOptimizerAdamFields structure should be pointed to by OptimizerAlgFields when using an Optimizer filter with optimization function BNNSOptimizerFunctionAdam.
+ The structure will not be cached internally and must be valid when calling the optimizer apply, therefore, values such as learning_rate can be modified between optimizer filter apply calls.
+
+ The error function E = L + R(W) where L is the loss function and R(W) is the regularization term.
+ The gradient g is dE/dW = dL/dW + dR(W)/dW
+ dL/dW could be clipped using clip_gradients and scaled using gradient_scale
+ dR(W)/dW could be scaled using regularization_scale
+
+ Implementation according to ADAM: A METHOD FOR STOCHASTIC OPTIMIZATION by Diederik P. Kingma, Jimmy Lei Ba (https://arxiv.org/pdf/1412.6980.pdf)
+
+ @field learning_rate learning rate
+ @field beta1 first moment constant. must be in [0,1)
+ @field beta2 second moment constant. must be in [0,1)
+ @field time_step time step. time step is maintained by user since optimizer is called for multiple layers with same time step. initial value must be 1, increase by 1 after optimizing all the layer paramers in the network.
+ @field epsilon epsilon addition for the division in the parameter update stage, similar to epsilon hat in the end of section 2 of the paper.
+ @field gradient_scale gradient scaling factor
+ @field regularization_scale regularization scaling factor
+ @field clip_gradients clip gradient between min and max values
+ @field clip_gradients_min minimum gradient values. ignored if clip_gradients is false
+ @field clip_gradients_max maximum gradient values. ignored if clip_gradients is false
+ @field regularization_func regularization function
+ */
+typedef struct {
+  float learning_rate;
+  float beta1;
+  float beta2;
+  float time_step;
+  float epsilon;
+  float gradient_scale;
+  float regularization_scale;
+  bool clip_gradients;
+  float clip_gradients_min;
+  float clip_gradients_max;
+  BNNSOptimizerRegularizationFunction regularization_func;
+} BNNSOptimizerAdamFields;
+
+/*!
+ @abstract RMSProp Fields
+ @discussion
+ Implements the RMSProp method as described in [1] (centered version) and [2] (original, non-centred version).
+
+ Weight w_i is updated using one of the formulae
+ Uncentered:
+    n_i = ɑ n_i + (1 - ɑ) (dL/dw_i)**2
+    Δ_i = γ Δ_i - η dL/dw_i / ( sqrt( n_i ) + ε )
+    w_i = w_i + Δ_i
+ Centered:
+    n_i = ɑ n_i + (1 - ɑ) (dL/dw_i)**2
+    g_i = ɑ g_i + (1 - ɑ) (dL/dw_i)
+    Δ_i = γ Δ_i - η dL/dw_i / ( sqrt( n_i - g_i**2 ) + ε )
+    w_i = w_i + Δ_i
+ The gradients dL/dw_i may optionally be clipped to a given range.
+
+ [1] "Generating Sequences With Recurrent Neural Networks", A. Graves, https://arxiv.org/pdf/1308.0850v5.pdf
+ [2] "Neural Networks for Machine Learning", Leacture 6a, G. Hinton, http://www.cs.toronto.edu/~tijmen/csc321/slides/lecture_slides_lec6.pdf
+
+ @field learning_rate the scheduled learning rate, which will be adjusted by the algorithm (η above)
+ @field alpha smoothing constant (ɑ above)
+ @field epsilon term added to denominator (ε above)
+ @field centered use the centered variant if true
+ @field momentum momentum decay rate (γ above) (set to 0 to disable momentum)
+ */
+typedef struct {
+  float learning_rate;
+  float alpha;
+  float epsilon;
+  bool centered;
+  float momentum;
+  float gradient_scale;
+  float regularization_scale;
+  bool clip_gradients;
+  float clip_gradients_min;
+  float clip_gradients_max;
+  BNNSOptimizerRegularizationFunction regularization_func;
+} BNNSOptimizerRMSPropFields;
+
+/*!
+ @abstract Normalization layer parameters
+ @discussion
+ normalize inputs by using mean, variance, beta and gamma.
+ beta and gamma are trainable parameters.
+ input and output descriptor must have the same dimensions.
+ Except for layer norm, beta, gamma, moving mean and moving variance width (descriptor size[0]) must be equal to number of input channels (descriptor size[2]).
+ For layer norm, beta and gamma currently must have the same dimensions as the input (normalization_axis = 0).
+ momentum is used to update the moving mean and moving variance during training and must be between 0 and 1
+ epsilon is used in the computation of 1/sqrt(variance + epsilon)
+
+ @field i_desc input descriptor
+ @field o_desc output descriptor
+ @field beta_desc beta parameter descriptor
+ -ignored if pointer is NULL
+ @field gamma_desc gamma parameter descriptor
+ -ignored if pointer is NULL
+ @field moving_mean pointer to the moving mean
+ - Only applicable to batch norm and instance norm. Ignored in layer norm and group norm.
+ If pointer is NULL, it means moving mean is not tracked in training or not used in inference.
+ @field moving_variance pointer to the moving variance
+ - Only applicable to batch norm and instance norm. Ignored in layer norm and group norm.
+ If pointer is NULL, it means moving variance is not tracked in training or not used in inference.
+ @field momentum momentum.
+ -must be between 0 and 1.
+ @field epsilon epsilon
+ @field activation fused activation layer to follow the batch normalization layer.
+ @field num_groups Divide the channels into this number of groups over which normalization statistics are computed.
+ The number of channels in i_desc must be divisible by the number of groups. This is only used in group norm.
+ @field normalization_axis The starting axis over which normalization applies. This is only used in layer norm.
+ normalization_axis = 0 means normalize over CHW.
+ normalization_axis = 1 means normalize over HW.
+ normalization_axis = 2 means normalize over W.
+ */
+typedef struct {
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor o_desc;
+  BNNSNDArrayDescriptor beta_desc;
+  BNNSNDArrayDescriptor gamma_desc;
+  BNNSNDArrayDescriptor moving_mean_desc;
+  BNNSNDArrayDescriptor moving_variance_desc;
+  float momentum;
+  float epsilon;
+  BNNSActivation activation;
+  size_t num_groups;
+  size_t normalization_axis;
+} BNNSLayerParametersNormalization;
+
+/*!
+ @abstract Dropout Layer Fields
+
+ @field i_desc - array descriptor for input
+ @field o_desc - array descriptor for output
+ @field rate dropout rate is the probability of an element or a group of elements is dropped out.  Range in [0, 1)
+ @field seed the seed for the random number generator - ignored if 0
+ @field control 8-bit bit mask indicating along which dimension the dropout decision is grouped(kept/dropped altogether) - for now only 4 LSBs have effects.
+ */
+typedef struct {
+  BNNSNDArrayDescriptor  i_desc;
+  BNNSNDArrayDescriptor  o_desc;
+  float                  rate;
+  uint32_t               seed;
+  uint8_t                control;
+} BNNSLayerParametersDropout;
+
+/*!
+ @abstract LSTM layer parameters
+ @discussion
+ LSTM layers parameters include:
+ - sequence descriptor to support different batch size for the sequence
+ - 3 input descriptors (input, hidden_input, cell_state_input)
+ - 3 output descriptors (output, hidden_output, cell_state_output)
+ - 4 compute gates (each gate has "extra input weights descriptor" (iw_desc) for the case where num of layers is > 1 and input size != hidden size
+ - activation gate for the hidden output
+ - dropout value
+ - sequence length, number of layers, batch size and bidirectional corresponds to various size fields in the parameters (see details below)
+  it is sufficient to set these values, "0" size in the NDArray descriptors will be treated as these values. non-zero size in the NDArray descriptors that don't match these values will result in BNNS Error
+ - to enable peepholes, set weights pointer in the gates descriptor (for example, set input_gate_layer[0].cw_desc.data)
+ - to enable bias, set bias pointer in the gates descriptor (for example, set forget_gate_layer[0].bias.data)
+ - input_hidden_descriptor will be treated as array's filled with 0 when input_hidden_descriptor.data is null
+ - input_cell_state_descriptor will be treated as array's filled with 0 when input_cell_state_descriptor.data is null
+ example LSTM computation
+ {
+  // input 1D array
+  const float x_0 = input_descriptor.data_desc;
+  const float h_0 = input_hidden_descriptor.data;
+  const float c_0 = input_cell_state_descriptor.data;
+
+  // output 1D array
+  float h_t = output_hidden_descriptor.data;
+  float c_t = output_cell_state_descriptor.data;
+
+  // temporary 1D array
+  float f_t[output_cell_state_descriptor.size[0]];
+  float i_t[output_cell_state_descriptor.size[0]];
+  float g_t[output_cell_state_descriptor.size[0]];
+  float o_t[output_hidden_descriptor.size[0]];
+
+  f_t = forget_gate_result(x_0, h_0, c_0); // see description in BNNSGateDescriptor
+  i_t = input_gate_result(x_0, h_0, c_0);; // see description in BNNSGateDescriptor
+  g_t = candidate_gate_result(x_0, h_0, c_0);; // see description in BNNSGateDescriptor
+
+  for (size_t o = 0; o < output_cell_state_descriptor.size[0]; o++)
+   c_t[o] = f_t[o] * C_t1[o] + i_t[o] * g_t[o];
+
+  o_t = output_gate_result(x_0, h_0, c_t);; // see description in BNNSGateDescriptor
+
+  for (size_t o = 0; o < output_hidden_descriptor.size[0]; o++)
+   h_t[o] = o_t[o] * hidden_activation.func(c_t[o]);
+ }
+
+ example of STACKED LSTM computation (multiple LSTMCell layers, num_layers > 1)
+ {
+  // input 1D array
+  const float x_0[input_size]; //  = input_descriptor.data_desc;
+
+  // input 2D arrays
+  const float h_0[num_layers][hidden_size]; //  = input_hidden_descriptor.data;
+  const float c_0[num_layers][hidden_size]; //  = input_cell_state_descriptor.data;
+
+  // output 1D array
+  float h_t = output_hidden_descriptor.data;
+  float c_t = output_cell_state_descriptor.data;
+
+  (h_t, c_t) = LASTMCell[0](x_0, h_0[0], c_0[0]); // compute first layer with x_0 as input
+  for (size_t l = 1; l < num_layers; l++) (h_t, c_t) = LASTMCell[1](h_t, h_0[l], c_0[l]); // compute remaining layers with h_t as input
+ }
+
+ example of sequence LSTM computation (seq_len > 1)
+ {
+  // input 2D array
+  const float x_0[seq_len][input_size]; //  = input_descriptor.data_desc;
+
+  // input 1D array
+  const float h_0 = input_hidden_descriptor.data;
+  const float c_0 = input_cell_state_descriptor.data;
+
+  // output 2D array
+  float output[seq_len][hidden_size]; // = output_descriptor.data_desc
+
+  // output 1D array
+  float h_t = output_hidden_descriptor.data;
+  float c_t = output_cell_state_descriptor.data;
+
+  (h_t, c_t) = LASTMCell[0](x_0[0], h_0, c_0); // compute first input with h_0 and c_0 as inputs
+  for (size_t s = 1; s < seq_len; s++)
+  {
+   output[s-1] = h_t; // store previous hidden output
+   (h_t, c_t) = LASTMCell[0](x_0[s], h_t, c_t); // compute remaining inputs with h_t and c_t as inputs
+  }
+  output[seq_len-1] = h_t; // store last hidden output
+ }
+
+ example of sequence bidirectional LSTM computation (seq_len > 1, batch_size > 1,  is_bidirectional == true)
+ {
+  // input 2D array
+  const float x_0[seq_len][batch_size][input_size]; //  = input_descriptor.data_desc;
+  const float h_0[2][batch_size][hidden size]; // = input_hidden_descriptor.data;
+  const float c_0[2][batch_size][hidden size]; // = input_cell_state_descriptor.data;
+
+  // output 4D array
+  float output[sequence length][batch_size][2][hidden size]; // = output_descriptor.data_desc
+
+  // output 3D array
+  float h_t[2][batch_size][hidden size]; // = output_hidden_descriptor.data;
+  float c_t[2][batch_size][hidden size]; // = output_cell_state_descriptor.data;
+
+  (h_t[0], c_t[0]) = LASTMCell[0](x_0[0], h_0[0], c_0[0]); // compute first input with h_0 and c_0 of the forward direction as inputs
+  for (size_t s = 1; s < seq_len; s++)
+  {
+   output[s-1][batch_size][0] = h_t; // store previous hidden output for the first direction
+   (h_t[0], c_t[0]) = LASTMCell[0](x_0[s], h_t[0], c_t[0]); // compute remaining inputs with h_t and c_t as inputs
+  }
+  output[seq_len-1][batch_size][0] = h_t; // store last hidden output of the forward direction
+
+  if (is_bidirectional)
+  {
+   (h_t[1], c_t[1]) = LASTMCell[0](x_0[seq_len-1], h_0[1], c_0[1]); // compute last input with h_0 and c_0 of the backward direction as inputs
+   for (size_t s = 1; s < seq_len; s++)
+   {
+    output[s-1][batch_size][1] = h_t; // store previous hidden output for the first direction
+    (h_t[1], c_t[1]) = LASTMCell[0](x_0[seq_len-s], h_t[1], c_t[1]); // compute remaining inputs in reverse order with h_t and c_t as inputs
+   }
+   output[0][batch_size][1] = h_t; // store last hidden output of the backward direction
+  }
+ }
+
+ @field input_size - number of elements in input
+ @field hidden_size - number of elements in hidden and cell state
+ @field num_layers - number of LSTM layers stacked together
+ @field seq_len - size of the sequential input
+ @field dropout - dropout ratio to apply between LSTM layers. doesn't apply to the last stacked layer, ignoerd when num_layers == 1
+ @field lstm_flags - bit control flags (see BNNSLayerFlagsLSTM)
+ @field batch_size - number of input & output samples
+ @field sequence_descriptor - 1D array of sequence length elements (uint) to determine the batch size for each step
+        (seq_len] > 1) and (sequence_descriptor.data == null) same batch_size will be used for all the sequence
+
+ - num_directions == 1 for unidirectional and 2 for bidirectional
+ @field input_descriptor - contain the descriptors of the input, hidden input and cell state input data
+        input_descriptor.data_desc - the hierarchy of the data should be [seq_len][batch_size][input_size] (C style multi array notation, seq_len X 2D array of batch_size X 1D array of  input_size elements)
+        input_descriptor.hidden_desc - the hierarchy of the data should be [num_layers][num_directions][batch_size][hidden_size] (C style multi array notation)
+        input_descriptor.cell_state_desc - the hierarchy of the data should be [num_layers][num_directions][batch_size][hidden_size] (C style multi array notation)
+ @field output_descriptor - contain the descriptors of the output, hidden output and cell state output data
+        output_descriptor.data_desc - output of all the sequence hidden output. the hierarchy of the data should be [seq_len][batch_size][num_directions][hidden_size] (C style multi array notation)
+        output_descriptor.hidden_desc - the last sequence hidden output. the hierarchy of the data should be [num_layers][num_directions][batch_size][hidden_size] (C style multi array notation)
+        output_descriptor.cell_state_desc - the last sequence cell state output. the hierarchy of the data should be [num_layers][num_directions][batch_size][hidden_size] (C style multi array notation)
+ @field forget_gate - forget descriptor (default activation is sigmoid), memory pointers ordered as [num_layers][num_directions][hidden_size][input_size/hidden_size] (C style multi array notation)
+ @field input_gate - input descriptor (default activation is sigmoid), memory pointers ordered as  [num_layers][num_directions][hidden_size][input_size/hidden_size] (C style multi array notation)
+ @field candidate_gate - candidate descriptor (default activation is tanh), memory pointers ordered as  [num_layers][num_directions][hidden_size][input_size/hidden_size] (C style multi array notation)
+ @field output_gate - output descriptor (default activation is sigmoid), memory pointers ordered as [num_layers][num_directions][hidden_size][input_size/hidden_size] (C style multi array notation)
+ @field hidden_activation - hidden activation layer to compute hidden output (default actviation tanh)
+ */
+typedef struct {
+  size_t input_size;
+  size_t hidden_size;
+  size_t batch_size;
+  size_t num_layers;
+  size_t seq_len;
+  float  dropout;
+  uint32_t lstm_flags;
+  BNNSNDArrayDescriptor sequence_descriptor;
+  BNNSLSTMDataDescriptor input_descriptor;
+  BNNSLSTMDataDescriptor output_descriptor;
+  BNNSLSTMGateDescriptor input_gate;
+  BNNSLSTMGateDescriptor forget_gate;
+  BNNSLSTMGateDescriptor candidate_gate;
+  BNNSLSTMGateDescriptor output_gate;
+  BNNSActivation hidden_activation;
+} BNNSLayerParametersLSTM;
+
+/*!
+ @abstract Arithmetic layer parameters
+ @discussion
+ Compute an arithmetic operation described by arithmetic_function.
+ Descriptors are assumed to represent the same data if their descriptors data pointer are the same in which case the descriptor type and descriptor sizes, strides and data type must match.
+ if input descriptors represent the same data, so should their gradient descriptors.
+ For example, for a multiplication operation y=x*x, in1 and in2 are both pointing to x. in1_delta and in2_delta should both be pointing to the same gradient dx.
+
+ @field arithmetic_function arithmetic function
+ @field arithmetic_function_fields a pointer to an arithmetic function field structure as described in BNNSArithmeticFunction, such as BNNSArithmeticBinary for arithmetic function BNNSArithmeticAdd
+ @field activation Layer activation function
+ */
+typedef struct {
+  BNNSArithmeticFunction arithmetic_function;
+  void* _Nonnull arithmetic_function_fields;
+  BNNSActivation activation;
+} BNNSLayerParametersArithmetic;
+
+/*! @abstract Permute Layer Parameters
+ *
+ *  @description
+ *  This layer copies one tensor to another whilst permuting the order of the axes.
+ *  It is assumed input and output axes are numbered as 0,1, ...N-1, where N is the dimension of the data layout.
+ *  the permutation array specifies the input axis source for each output axis, such that the K'th element in the permutation array specify the input axis source for the K'th axis in the output descriptor
+ *  for example, a permutation array [2,1,0] applied on a BNNSDataLayoutImageCHW tensor will result in axis reverse such that output axis 0 is input axis 2, output axis 1 is input axis 1, and output axis 2 is input axis 0.
+
+ *  notice:
+ *  input and output data layout dimensions and data type must match
+ *  output tensor sizes must be reordered according to the permutation specified in the permutation array
+ *  permutation array values in indexes equal or beyond tenor dimension are being ignored
+ *
+ *  @field i_desc input descriptor
+ *  @field o_desc output descriptor
+ *  @field permutation permutation array
+ */
+typedef struct {
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor o_desc;
+  size_t permutation[BNNS_MAX_TENSOR_DIMENSION];
+} BNNSLayerParametersPermute;
+
+/*! @abstract Tensor Contraction Layer Parameters
+ *
+ *  @discussion
+ *  This layer performs an arbitrary tensor contraction.
+ *  A tensor contraction is a summation of the elements of two tensors over one or more indices. We represent this
+ *  in the operation argument as a string using Einstein's summation convention.
+ *  For example, the string
+ *      "a_ijp, b_ijq -> o_pq"
+ *  would represent the operation
+ *      o_pq = alpha * \sum_{i,j} a_ijp * b_ijq.
+ *  Inputs may be either trained parameters or inputs.
+ *  If the name preceding the underscore is 'w' the tensor is assumed to be a trained parameter (weights), otherwise it is
+ *  assumed to be an input (the letter has no other effect and may be whatever the user wishes). At most one of the inputs
+ *  may be a trained parameter.
+ *  If the names of the left-hand side inputs match, the operation is assumed to be the contraction of a tensor with itself (to e.g.
+ *  calculate the Gram matrix or a dot product).
+ *  In the case of one of the inputs being a weight or the operation is contraction of a tensor with itself, the regular BNNSFilterApply
+ *  and BNNSFilterApplyBatch functions may be used with the resulting layer.
+ *  If the operation has two inputs, the BNNSFilterApplyTwoInput or BNNSFilterApplyTwoInputBatch functions must be used instead.
+ *
+ *  This layer may also be used to copy from one layer to another with a permutation of indices.
+ *  For example, the string
+ *      "a_ij -> c_ji"
+ *  would represent the operation
+ *      C = alpha * A^T.
+ *
+ *  Broadcasting is supported by using '*' as the final index, e.g. "a_ij*, b_ij -> c_*" would match additional indices of a and c. * only
+ *  ever represents indices that occur on both sides of the operation, and never an index over which summation is performed. A *
+ *  on one side will only match indices represent by a * on the other side, and never indices represented by a letter. The wildcard may
+ *  occur at either the start or end of the index sequence, however it must occur in the same position (start or end) for all operands.
+ *
+ *  Note that where index letters are matched, the sizes of the corresponding dimensions for the tensors must also match, unless one
+ *  tensor has size 1, in which case it will be repeated (broadcast) to match the corresponding dimension.
+ *
+ *  @field operation string as described above
+ *  @field alpha Scaling to be applied to result
+ *  @field beta Scaling to be applied to output before adding result. Must be 0.0 or 1.0.
+ *  @field iA_desc Descriptor of the A input matrix
+ *  @field iB_desc Descriptor of the B input matrix
+ *  @field o_desc Descriptor of the output matrix
+ */
+typedef struct {
+  const char *operation;
+  float alpha;
+  float beta;
+  BNNSNDArrayDescriptor iA_desc;
+  BNNSNDArrayDescriptor iB_desc;
+  BNNSNDArrayDescriptor o_desc;
+} BNNSLayerParametersTensorContraction;
+
+/*! @abstract Gram Matrix Layer Parameters
+ *
+ *  @discussion
+ *  The Gram matrix is calculated as:
+ *    G[ f, c ] = alpha * sum_{i,j} x[ i, j, f ] * x[ i, j, c ]
+ *
+ *  Any additional dimensions are broadcast.
+ *  This operation is equivalent to using the TensorContraction layer with operation string "x_*ijf, x_*ijc -> G_*fc".
+ *
+ *  @field alpha Scaling to be applied to the result
+ *  @field i_desc The tensor x.
+ *  @field o_desc The tensor G.
+ */
+typedef struct {
+  float alpha;
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor o_desc;
+} BNNSLayerParametersGram;
+
+/*! @abstract Resize Layer Parameters
+ *
+ *  @discussion
+ *  Resize from between differently sized tensor using the specified method.
+ *
+ *  Resize is only performed in dimensions where tensor sizes differ between input and output.
+ *  Resized dimensions must all either upsample or downsample. A mixture of the two is not permitted.
+ *
+ *  @field method - The interpolation method to use
+ *  @field i_desc - NDArray descriptor for the input tensor.
+ *  @field o_desc - NDArray descriptor for the output tensor. Dimensions must be an integral
+ *                  multiple of those used for i_desc.
+ *  @field align_corners - If true, aligns the corners of the upscaling grid to the centre of
+ *                         scaling dimensions rather than the edges.
+ */
+typedef struct {
+  BNNSInterpolationMethod method;
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor o_desc;
+  bool align_corners;
+} BNNSLayerParametersResize;
+
+/*! @abstract Broadcast Matrix Multiplication Layer Parameters
+ *
+ *  @description
+ *  Given two tensors calculate the tensor that results from performing the matrix
+ *  multiplication on the last two indices. Indices other than the last two are matched
+ *  from the back. If one tensor has higher dimension than the other, the lower rank matrix
+ *  is broadcast in the missing dimensions. If a tensor has size 1 in a dimensions, then it
+ *  is broadcast to match the size in the matching dimension of the other tensor.
+ *  The output tensor may optionally be scaled by a scalar α, and the last two indices of
+ *  each tensor may be transposed.
+ *
+ *  For example, if we have A_ijk and B_pqrkt, then indices i and r are matched and must
+ *  have the same size. The following multiplications are performed:
+ *  for p = 0:size(B,0)-1
+ *    for q = 0:size(B,1)-1
+ *      for r = 0:size(B,2)-1
+ *        // Matrix multiplication on last two indices
+ *        for j = 0:size(A,1)-1
+ *          for t = 0:size(B,4)-1
+ *            c_pqrjt = β c_pqrjt  + α \sum_k a_rjk b_pqrkt
+ *  where alpha is scalar scaling factor.
+ *  If dimension i of A had size 1, then we would broadcast in that dimension, with the final
+ *  line of pseudocode above becoming
+ *            c_pqrjt = β c_pqrjt  + α \sum_k a_1jk b_pqrkt
+ *
+ *  This layer is equivalent to the tensor contraction layer with one of the operation strings:
+ *      transA    transB    operation
+ *        F           F        "a_*ik, b_*kj -> c_*ij"
+ *        F           T        "a_*ik, b_*jk -> c_*ij"
+ *        T           F        "a_*ki, b_*kj -> c_*ij"
+ *        T           T        "a_*ki, b_*jk -> c_*ij"
+ *
+ *  @field alpha - scalar by which to scale the result
+ *  @field beta - scalar by which to scale output before adding result. Must be 0.0 or 1.0.
+ *  @field transA - if true, transposes the last two dimensions of A
+ *  @field transB - if true, transposes the last two dimensions of B
+ *  @field quadratic - if true, it is assumed that this operation the multiplication of the matrix with itself, and inputB is ignored.
+ *         This will make no difference on inference (except that higher performance may be achieved if quadratic=true),
+ *         however the backward gradient calculation will be incorrect (or rather the desired gradient will otherwise be the sum
+ *         of inputA_delta and inputB_delta if quadratic=false).
+ *  @field a_is_weights - if true, the matrix A is treated as weights (i.e. fixed across all matrices in a batch on inference,
+ *         accumulates gradients across a batch during training)
+ *  @field b_is_weights - if true, the matrix A is treated as weights (i.e. fixed across all matrices in a batch on inference,
+ *         accumulates gradients across a batch during training)
+ *  @field iA_desc - descriptor for tensor A
+ *  @field iB_desc - descriptor for tensor B
+ *  @field o_desc - descriptor for tensor C
+ */
+typedef struct {
+  float alpha;
+  float beta;
+  bool transA;
+  bool transB;
+  bool quadratic;
+  bool a_is_weights;
+  bool b_is_weights;
+  BNNSNDArrayDescriptor iA_desc;
+  BNNSNDArrayDescriptor iB_desc;
+  BNNSNDArrayDescriptor o_desc;
+} BNNSLayerParametersBroadcastMatMul;
+
+/*! @abstract Multihead Attention Parameters
+ *
+ *  @discussion
+ *  This layer implements the multihead attention layer as described in the paper
+ *  "Attention is All You Need" by A. Vaswani, N. Shazeer, N.Parmar, J. Uszkoreit, L. Jones, A. Gomez, L.Kaiser and I. Polosukhin.
+ *
+ *  Each input Q, K, V is projected num_head times and an attention calculation performed on each result, before the concatenated
+ *  results are projected down to obtain an output. An optional dropout may be applied to the final result.
+ *
+ *  MultiheadAttention(Q, K, V) = concat(head_1, ... head_h) Wᴼ + epᴼᵀ                     where e is the vector of all 1s, and pᴼ is a bias vector
+ *  head_i = Attention(QWᴾ_i + epᴾᵀ, KWᴷ_i + epᴷᵀ, VWⱽ_i + epⱽᵀ)                              where e is the vector of all 1s, and pᴾ, pᴷ and pⱽ are bias vectors
+ *  Attention(Q, K, V) = dropout( softmax( mask( 1/sqrt(d_key) * Q [K; bᴷ; 0]ᵀ ) ) ) [V; bⱽ; 0]        where bᴷ and bⱽ are optional bias vectors and 0 row is added iff add_zero_attn is true.
+ *  mask(R) = { r_ij + x_ij      if key_mask[ j ] is false, where X is the matrix described by the add_to_attention parameter
+ *          { -inf                if key_mask[ j ] is true
+ *
+ *  The following are optional:
+ *  - The use of projection bias vectors pᴾ, pᴷ, pⱽ, and pᴼ.
+ *  - The use of attention bias vectors bᴷ and bⱽ.
+ *  - The addition of the zero attention row.
+ *  - The use of a key_mask.
+ *  - The addition of X to the attention (this can be controlled on a per-apply call basis).
+ *
+ *  The following values are inferred from the input descriptors:
+ *  num_heads - number of heads in the model, inferred from query.weights->size[2]
+ *  target_length - target sequence length, inferred from query.target_desc->size[0]
+ *  source_length - source sequence length, inferred from key.target_desc->size[0]
+ *  d_model - dimension of model, inferred from query.target_desc->size[1]
+ *  d_key - dimension of key space, inferred from key.weights->size[1]
+ *  d_value - dimension of value space, inferred from output.target_desc->size[1]
+ *
+ *  Typical usage would be to set d_key = d_value = d_model / num_heads such that the total work
+ *  involved is similar to that of a single headed attention layer of d_model dimension.
+ *
+ *  @field query describes the query-related input parameters and projection:
+ *         .target_desc - a 2D tensor of shape target_length x d_model used as an input (Q above)
+ *         .weights - a 3D tensor of shape d_model x d_key x num_heads giving a projection for each head from Q
+ *                    to a d_key size space (Wᴾ above)
+ *         .bias - a 2D tensor of shape d_key x num_heads added as a bias during the projection from Q (pᴾ above)
+ *  @field key describes the key-related input parameters and projection:
+ *         .target_desc - a 2D tensor of shape source_length x d_model used as an input (K above)
+ *         .weights - a 3D tensor of shape d_model x d_key x num_heads giving a projection for each head from K
+ *                    to a d_key size space (Wᴷ above)
+ *         .bias - a 2D tensor of shape d_key x num_heads added as a bias during the projection from K (pᴷ above)
+ *  @field value describes the value-related input parameters and projection:
+ *         .target_desc - a 2D tensor of shape source_length x d_model used as an input (V above)
+ *         .weights - a 3D tensor of shape d_model x d_value x num_heads giving a projection for each head from V
+ *                    to a d_value size space (Wⱽ above)
+ *         .bias - a 2D tensor of shape d_value x num_heads added as a bias during the projection from V (pⱽ above)
+ *  @field add_zero_attn If true, a row of zeroes is added to the projected K and to V inputs to the Attention calculation
+ *  @field key_attn_bias Optional, a 2D tensor of shape d_key x num_heads that is added as part of the attention calculation (bᴷ above)
+ *         If not required, set key_attn_bias.data=NULL. If present, value_attn_bias must also be present.
+ *  @field value_attn_bias Optional, a 2D tensor of shape d_value x num_heads that is added as part of the attention calculation (bⱽ above)
+ *         If not required, set value_attn_bias.data=NULL. If present, key_attn_bias must also be present.
+ *  @field output describes the output tensor and associated projection:
+ *         .target_desc - a 2D tensor of shape target_length x d_model used for output of the result
+ *         .weights - a 2D tensor of shape num_heads*d_value x d_model used to combine all heads into a single output (Wᴼ above)
+ *         .bias - a 1D tensor of shape d_model added to the final result (pᴼ above)
+ *  @field dropout the dropout probability (no dropout is performed if dropout is outside the range (0, 1)
+ *  @field seed random seed used for dropout layer
+ */
+typedef struct {
+  BNNSMHAProjectionParameters query;
+  BNNSMHAProjectionParameters key;
+  BNNSMHAProjectionParameters value;
+  bool add_zero_attn;
+  BNNSNDArrayDescriptor key_attn_bias;
+  BNNSNDArrayDescriptor value_attn_bias;
+  BNNSMHAProjectionParameters output;
+  float dropout;
+  uint32_t seed;
+} BNNSLayerParametersMultiheadAttention;
+
+/*!
+ @discussion computing reduction function across selected dimensions
+ specify the reduction axis by setting the o_desc.size[i] =1 (other dimensions must be similar to the input size)
+ example:
+ input [3][2][3], output [3][2][1] would be reduction on the width
+ input [3][2][4], output [1][2][4] would be reduction on the channel
+ input [3][2][4], output [1][2][1] would be reduction on the channel and width
+
+ - support only fp16/fp32 input and output (for now)
+ - reduction function will be computed in fp32
+ - when w_desc.data is set reduction is weighted (for each dimension, w_desc.size[i] == i_desc.size[i])
+ - for SumLog operation, epsilon is added for each log operation
+
+ Sum reduction on channel example:
+ input [3][2][4], output [1][2][4]
+ for (size_t h = 0; h < 2; h++)
+ {
+  for (size_t w = 0; w < 4; w++)
+  {
+    float sum = 0.0f;
+    for (size_t c = 0; c < 3; c++)
+    {
+      float w_val = 1.0f;
+      if (weights.data) w_val = weights.data[c*2*4 + h*4 + w];
+      sum += input.data[c*2*4 + h*4 + w] * w_val;
+    }
+    output.data[h*4 + w] = sum;
+  }
+ }
+
+ Mean by Non Zero weights on width example
+ input [3][2][4], output [3][2][1], weights[3][2][4]
+ for (size_t c = 0; c < 3; c++)
+ {
+  for (size_t h = 0; h < 2; h++)
+  {
+    float sum = 0.0f;
+    float count = 0.0f;
+    for (size_t w = 0; w < 4; w++)
+    {
+      if ((weights.data) && (weights.data[c*2*4 + h*4 + w] != 0.0f)
+      {
+        w_val = weights.data[c*2*4 + h*4 + w];
+        count += 1.0f;
+        sum += input.data[c*2*4 + h*4 + w] * w_val;
+      }
+    }
+    output.data[c*2*4 + h] = sum / count;
+  }
+ }
+
+ @field i_desc - input descriptor (pointer, data type, dimensions, dimension stride)
+ @field o_desc - output descriptor (pointer, data type, dimensions, dimension stride)
+ @field w_desc - weights descriptor when needed (pointer, data type, dimensions, dimension stride)
+ @field reduce_func - reduction function across chosen axis
+ @field epsilon - value added to SumLog reduction
+ */
+typedef struct {
+  BNNSNDArrayDescriptor i_desc;
+  BNNSNDArrayDescriptor o_desc;
+  BNNSNDArrayDescriptor w_desc;
+  BNNSReduceFunction    reduce_func;
+  float                 epsilon;
+} BNNSLayerParametersReduction;
+
+/*!
+ @abstract Padding Layer Fields
+
+ @field i_desc                tensor descriptor for input
+ @field o_desc               tensor descriptor for output.  For each dimension of the tensor ‘dim', the output size should  equal to i_desc.size[dim] + padding[dim][0] + padding[dim][1].
+ @field padding_size     number of padding elements to add before and after the original data.
+                    padding[d][0] gives the number of elements before, and padding[d][1] the number of elements after the data in dimension d.
+                    Elements of the array that do not correspond to dimensions included in the tensor layout are not accessed.
+ @field padding_mode   padding mode
+ @field padding_value    the value to fill the padding area if BNNSPaddingModeConstant is used.  Up to 4 bytes can be stored, and first 'size' bytes are used depending on the data type.
+ */
+
+typedef struct {
+    BNNSNDArrayDescriptor   i_desc;
+    BNNSNDArrayDescriptor   o_desc;
+    size_t                  padding_size[BNNS_MAX_TENSOR_DIMENSION][2];
+    BNNSPaddingMode         padding_mode;
+    uint32_t                padding_value;
+} BNNSLayerParametersPadding;
+
+#pragma mark - Deprecated
+
+/*!
+
+ @abstract Image stack descriptor (DEPRECATED, Use BNNSNDArrayDescriptor)
+
+ @discussion
+ An image stack is a sequence of images with the same width and height. Each image in the sequence is called a channel.
+ For example, a RGB image will be stored as three separate channels. A pixel has only one scalar value, stored using the type
+ described by <tt>data_type</tt>.
+
+ Pixel <tt>P(c,x,y)</tt> at position <tt>(x,y)</tt> in channel <tt>c</tt> is stored in
+ <tt>data[x + row_stride * y + image_stride * c]</tt>, with
+ <tt>x=0..width-1</tt>,
+ <tt>y=0..height-1</tt>,
+ <tt>c=0..channels-1</tt>. <tt>row_stride &geq; width</tt>, <tt>image_stride &geq; row_stride * height</tt>.
+
+ Int<n> types are converted to floating point using float Y = DATA_SCALE * (float)X + DATA_BIAS, and back to integer using Int<n> X = convert_and_saturate(Y / DATA_SCALE - DATA_BIAS)
+
+ @field width Image width
+ @field height Image height
+ @field channels Number of images in stack
+ @field row_stride Increment (in values) between image rows
+ @field image_stride Increment (in values) between image channels
+ @field data_type Storage data type for image values. INDEXED data types are not allowed here.
+ @field data_scale Conversion scale for image values, used for INT,UINT data types only
+ @field data_bias Conversion bias for image values, used for INT,UINT data types only
+
+ */
+typedef struct {
+
+  size_t width;
+  size_t height;
+  size_t channels;
+  size_t row_stride;
+  size_t image_stride;
+
+  BNNSDataType data_type;
+  float        data_scale;
+  float        data_bias;
+
+} BNNSImageStackDescriptor
+__API_DEPRECATED("BNNS switched to new Layer Parameters data structures",macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+
+/*!
+
+ @abstract Vector format descriptor (DEPRECATED, Use BNNSNDArrayDescriptor)
+
+ @discussion
+ Represents a vector of dimension <tt>size</tt>.
+ Each vector element is a scalar value, stored using the type specified in <tt>data_type</tt>.
+
+ Component <tt>V(i)</tt> at index <tt>i</tt> is stored in <tt>data[i]</tt>, with <tt>i=0..size-1</tt>.
+
+ Int<n> types are converted to floating point using float Y = DATA_SCALE * (float)X + DATA_BIAS, and back to integer using Int<n> X = convert_and_saturate(Y / DATA_SCALE - DATA_BIAS)
+
+ @field size Vector dimension
+ @field data_type Storage data type for vector values. INDEXED data types are not allowed here.
+ @field data_scale Conversion scale for vector values, used for INT,UINT data types only
+ @field data_bias Conversion bias for vector values, used for INT,UINT data types only
+
+ */
+typedef struct {
+
+  size_t size;
+
+  BNNSDataType data_type;
+  float        data_scale;
+  float        data_bias;
+
+} BNNSVectorDescriptor
+__API_DEPRECATED("BNNS switched to new Layer Parameters data structures", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+
+/*!
+
+ @abstract Common layer parameters (DEPRECATED, Use BNNSNDArrayDescriptor)
+
+ @discussion Int<n> types are converted to floating point using float Y = DATA_SCALE * (float)X + DATA_BIAS, and back to integer using Int<n> X = convert_and_saturate(Y / DATA_SCALE - DATA_BIAS)
+
+ @field data Pointer to layer values (weights, bias), layout and size are specific to each layer
+ @field data_type Storage data type for the values stored in <tt>data</tt>
+ @field data_scale Conversion scale for values, used for INT data types only, ignored for INDEXED and FLOAT data types
+ @field data_bias Conversion bias for values, used for INT data types only, ignored for INDEXED and FLOAT data types
+ @field data_table Conversion table (256 values) for indexed floating point data, used for INDEXED data types only
+
+ */
+typedef struct {
+
+  const void * _Nullable  data;
+  BNNSDataType            data_type;
+  float                   data_scale;
+  float                   data_bias;
+  const float * _Nullable data_table;
+
+} BNNSLayerData
+__API_DEPRECATED("BNNS switched to new Layer Parameters data structures", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+
+/*!
+
+ @abstract Convolution parameters (DEPRECATED, Use BNNSLayerParametersConvolution)
+
+ @discussion
+ The convolution product Output = Weights &times; Input is defined as follows.  Pixel <tt>Output(o,x,y)</tt> of the output image stack receives:
+ <br><tt>Output(o,x,y) = &sum;<sub>i,kx,ky</sub> Weight(o,i,kx,ky) * Input(i,x_stride * x + kx,y_stride * y + ky)</tt> with
+ <tt>kx=0..k_width-1</tt>, <tt>ky=0..k_height-1</tt>,
+ <tt>i=0..in_channels-1</tt>, <tt>o=0..out_channels-1</tt>,
+ <tt>x=0..out_width-1</tt>, <tt>y=0..out_height-1</tt>.
+
+ After the convolution is applied, the output is updated with bias and/or activation function as follows:
+ <br><tt>Output(o,x,y) = ActivationFunction( Bias(o) + Output(o,x,y) )</tt>.
+
+ Dimensions must satisfy:
+ <br><tt>in_width + 2 * x_padding = x_stride * ( out_width - 1 ) + k_width</tt>, and <tt>in_height + 2 * y_padding = y_stride * ( out_height - 1 ) + k_height</tt>.
+ <br>A common use case is <tt>x_stride=y_stride=1</tt>, and <tt>x_padding=y_padding=0</tt>. In that case, <tt>in_width = out_width + k_width - 1</tt>, and <tt>in_height = out_height + k_height - 1</tt>.
+
+ Padding is a border of 0 values virtually added to the input image.
+
+ Coefficient <tt>Weight(o,i,kx,ky)</tt> for output image <tt>o=0..out_channels-1</tt>, input image <tt>i=0..in_channels-1</tt>, and kernel point (kx,ky) is
+ stored in <tt>weights[kx + k_width * (ky + k_height * (i + in_channels * o))]</tt>, where
+ the convolution kernel dimensions are <tt>k_width,k_height</tt>.
+
+ @field x_stride X increment in the input image
+ @field y_stride Y increment in the input image
+ @field x_padding X padding, virtual 0 values added to the left and right of each channel of the input stack
+ @field y_padding Y padding, virtual 0 values added to the top and bottom of each channel of the input stack
+ @field k_width Width of the convolution kernel
+ @field k_height Height of the convolution kernel
+ @field in_channels Number of input channels
+ @field out_channels Number of output channels
+ @field weights Convolution weights, <tt>k_width * k_height * in_channels * out_channels</tt> values, with the layout described in the discussion
+ @field bias Layer bias, <tt>out_channels</tt> values, one for each output channel
+ @field activation Layer activation function
+
+*/
+typedef struct __API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersConvolution", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) {
+
+  size_t x_stride;
+  size_t y_stride;
+  size_t x_padding;
+  size_t y_padding;
+  size_t k_width;
+  size_t k_height;
+  size_t in_channels;
+  size_t out_channels;
+
+  BNNSLayerData weights;
+  BNNSLayerData bias;
+  BNNSActivation activation;
+
+} BNNSConvolutionLayerParameters
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersConvolution", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+
+/*!
+
+ @abstract Fully connected layer parameters (DEPRECATED, Use BNNSLayerParametersFullyConnected)
+
+ @discussion
+ The output of a fully connected layer is the result of a matrix-vector product.
+ The output vector is defined by <tt>Output(o) = &sum;<sub>i</sub> Weight(o,i) * Input(i)</tt> for <tt>i=0..in_size-1</tt>, <tt>o=0..out_size-1</tt>.
+
+ Coefficient <tt>Weight(o,i)</tt> is stored in <tt>weights[i + o * in_size]</tt>.
+
+ After the matrix product, the output is updated with bias and/or activation function as follows:
+ <br><tt>Output(o) = ActivationFunction( Bias(o) + Output(o) )</tt>.
+
+ @field in_size Size of input vector
+ @field out_size Size of output vector
+ @field weights Matrix coefficients, <tt>in_size * out_size</tt> values, with the layout described in the discussion
+ @field bias Layer bias, <tt>out_size</tt> values, one for each output component
+ @field activation Layer activation function
+
+*/
+typedef struct __API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersFullyConnected", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) {
+  size_t in_size;
+  size_t out_size;
+
+  BNNSLayerData weights;
+  BNNSLayerData bias;
+  BNNSActivation activation;
+
+} BNNSFullyConnectedLayerParameters
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersFullyConnected", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+
+/*!
+ @abstract Pooling layer parameters (DEPRECATED, Use BNNSLayerParametersPooling)
+
+ @discussion
+ The pooling is defined as follows.  Pixel <tt>Output(o,x,y)</tt> of the output image stack receives:
+ <br><tt>Output(o,x,y) = PoolingFunction( Input(o,x_stride * x + kx,y_stride * y + ky) )</tt> with <tt>kx=0..k_width-1</tt>, <tt>ky=0..k_height-1</tt>,
+ <tt>o=0..out_channels-1</tt>, <tt>x=0..out_width-1</tt>, <tt>y=0..out_height-1</tt>.
+
+ After the pooling is applied, the output is updated with bias and/or activation function as follows:
+ <br><tt>Output(o,x,y) = ActivationFunction( Bias(o) + Output(o,x,y) )</tt>.
+
+ Dimensions must satisfy:
+ <br><tt>in_width + 2 * x_padding >= x_stride * (out_width - 1) + 1</tt>,
+ <br><tt>iin_height + 2 * y_padding >= p->y_stride * (o->height - 1) + 1</tt>.
+
+ Padding is a border of 0 values virtually added to the input image.
+
+ @field x_stride X increment in the input image
+ @field y_stride Y increment in the input image
+ @field x_padding X padding, virtual 0 values added to the left and right of each channel of the input stack
+ @field y_padding Y padding, virtual 0 values added to the top and bottom of each channel of the input stack
+ @field k_width Width of the pooling kernel
+ @field k_height Height of the pooling kernel
+ @field in_channels Number of input channels
+ @field out_channels Number of output channels
+ @field pooling_function Selects the pooling function to apply to each sample
+ @field bias Layer bias, <tt>out_channels</tt> values
+ @field activation Layer activation function
+ */
+
+typedef struct __API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersPooling", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) {
+  size_t x_stride;
+  size_t y_stride;
+  size_t x_padding;
+  size_t y_padding;
+  size_t k_width;
+  size_t k_height;
+  size_t in_channels;
+  size_t out_channels;
+
+  BNNSPoolingFunction pooling_function;
+  BNNSLayerData bias;
+  BNNSActivation activation;
+
+} BNNSPoolingLayerParameters
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersPooling", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+
+#pragma mark - Filter parameters
+
+/*!
+
+ @abstract Common filter parameters
+
+ @field flags
+ A logical OR of zero or more values from BNNSFlags.
+
+ @field n_threads
+ If 0, use the best number of threads for the current machine.
+ Otherwise, specifies the number of worker threads to execute.
+
+ @field alloc_memory
+ If not NULL, will be called to allocate memory. Otherwise, posix_memalign() will be called.
+ Must be compatible with the free_memory function.
+
+ @field free_memory
+ If not NULL, will be called to deallocate memory. Otherwise, free() will be called.
+ Must be compatible with the alloc_memory function.
+
+ */
+typedef struct {
+
+  uint32_t flags;
+  size_t n_threads;
+  BNNSAlloc _Nullable alloc_memory;
+  BNNSFree _Nullable free_memory;
+
+} BNNSFilterParameters;
+
+#if !__has_include( <Availability.h> )
+# undef __API_DEPRECATED_WITH_REPLACEMENT
+# undef __API_DEPRECATED
+#endif
+
+#if __has_feature(assume_nonnull)
+  _Pragma("clang assume_nonnull end")
+#else
+# undef _Nullable
+# undef _Null_unspecified
+# undef _Nonnull
+#endif
+
+#endif /* __BNNS_STRUCTURES_HEADER__ */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h	2020-02-29 01:48:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/Sparse/Solve.h	2020-06-18 10:42:18.000000000 -0400
@@ -375,6 +375,9 @@
  *  column.
  *  If the blockSize is 1, then this format is exactly equivalent to standard
  *  CSC format.
+ *  CSR format data can be simulated by using a blockSize of 1 and setting
+ *  the transpose attribute (strictly this is still a transposed CSC matrix, so
+ *  rowCount and columnCount will be transposed compared to true CSR).
  *
  *  @field rowCount Number of (block) rows in matrix.
  *
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/cblas.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/cblas.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/cblas.h	2020-03-09 19:11:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/cblas.h	2020-06-18 10:43:33.000000000 -0400
@@ -834,10 +834,10 @@
  *
  * Instead, if you wish to change the default BLAS error handling (which is to
  * print an english error message and exit( )), you need to install your own
- * error handlger by calling SetBLASParamErrorProc.
+ * error handler by calling SetBLASParamErrorProc.
  *
  * Your error handler should adhere to the BLASParamErrorProc interface; it
- * need to terminate program execution.  If your error handler returns normally,
+ * need not terminate program execution.  If your error handler returns normally,
  * then the BLAS call will return normally following its execution without
  * performing any further processing.                                         */
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h	2020-03-09 19:11:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h	2020-06-18 10:43:33.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Basic Algebraic Operations for AltiVec
  
-     Version:    vecLib-735.100
+     Version:    vecLib-758.0
  
      Copyright:  Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h	2020-03-09 19:11:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h	2020-06-09 03:06:10.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Algebraic and logical operations on large operands.
  
-     Version:    vecLib-735.100
+     Version:    vecLib-758.0
  
      Copyright:  Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h	2020-03-06 13:48:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h	2020-06-09 03:06:10.000000000 -0400
@@ -3,7 +3,7 @@
 
     Contains:   AltiVec DSP Interfaces
 
-    Version:    vecLib-735.100
+    Version:    vecLib-758.0
 
     Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
 
@@ -238,8 +238,8 @@
     vDSP_Version0 is a major version number.
     vDSP_Version1 is a minor version number.
 */
-#define vDSP_Version0   735
-#define vDSP_Version1   100
+#define vDSP_Version0   758
+#define vDSP_Version1   0
 
 
 /*  Define types:
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h	2020-05-02 22:38:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h	2020-06-18 10:47:25.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-735.100
+     Version:    vecLib-758.0
  
      Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h	2020-05-02 22:40:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h	2020-06-18 10:42:18.000000000 -0400
@@ -1,5 +1,5 @@
 /*
-vForce.h (from vecLib-735.100)
+vForce.h (from vecLib-758.0)
 Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
 
 @APPLE_LICENSE_HEADER_START@
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h	2020-03-06 13:48:34.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h	2020-06-18 10:47:25.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-735.100
+     Version:    vecLib-758.0
  
      Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h	2020-02-29 02:15:50.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h	2020-06-18 10:55:53.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-735.100
+     Version:    vecLib-758.0
  
      Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h	2020-03-06 13:50:10.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h	2020-06-18 10:56:51.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   vector and matrix functions for AltiVec
  
-     Version:    vecLib-735.100
+     Version:    vecLib-758.0
  
      Copyright:  Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h	2020-03-09 19:13:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h	2020-06-18 10:42:18.000000000 -0400
@@ -1,4 +1,4 @@
-/*  vfp.h (from vecLib-735.100)
+/*  vfp.h (from vecLib-758.0)
  *  Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
  *
  *  Overview:

```