#MetalPerformanceShaders.framework

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h	2018-01-04 19:55:56.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Headers/MetalPerformanceShaders.h	2018-01-27 02:22:49.000000000 -0500
@@ -583,9 +583,9 @@
  *  base class are provided to help you implement these steps as efficiently as possible.
  *
 
- *      MPSCNNNeuron                    <MPSNeuralNetwork/MPSCNNConvolution.h>       Neuron activation function filter
+ *      MPSCNNNeuron                    <MPSNeuralNetwork/MPSCNNNeuron.h>            Neuron activation function filter
  *      Activation filter types:
- *          MPSCNNNeuronTypeLinear      A linear neuron activation function
+ *          MPSCNNNeuronTypeLinear                                                   A linear neuron activation function
  *          MPSCNNNeuronTypeReLU                                                     A neuron activation function with rectified linear units
  *          MPSCNNNeuronTypeSigmoid                                                  A sigmoid neuron activation function 1/(1+e**-x)
  *          MPSCNNNeuronTypeHardSigmoid                                              A hard sigmoid neuron activation function clamp((a*x)+b, 0, 1)
@@ -596,6 +596,9 @@
  *          MPSCNNNeuronTypeELU                                                      A parametric ELU neuron activation function x<0 ? (a*(e**x-1)) : x
  *          MPSCNNNeuronTypeReLUN                                                    A rectified linear N neuron activation function min((x>=0?x:a*x), b)
  *          MPSCNNNeuronTypePReLU                                                    ReLU, except a different a value is provided for each feature channel
+ *          MPSCNNNeuronPower                                                        A Power neuron activation function (a*x+b)^c
+ *          MPSCNNNeuronExponential                                                  A Exponential neuron activation function c^(a*x+b)
+ *          MPSCNNNeuronLogarithm                                                    A Logarithm neuron activation function log_c(a*x+b)
  *      MPSCNNConvolution               <MPSNeuralNetwork/MPSCNNConvolution.h>       A 4D convolution tensor
  *      MPSCNNConvolutionTranspose      <MPSNeuralNetwork/MPSCNNConvolution.h>       A 4D convolution transpose tensor
  *      MPSCNNFullyConnected            <MPSNeuralNetwork/MPSCNNConvolution.h>       A fully connected CNN layer
@@ -1115,6 +1118,55 @@
  *  -sourceRegionForDestinationSize: to find the MPSRegion needed
  *  for each tile.
  *
+ *  @section using_graph_for_training   Using MPSNNGraph for Training
+ *  This version of MPSNNGraph uses an explicit node structure to graph out
+ *  the training process. That is, you must build out the training segment
+ *  of the graph manually in addition to the inference passes. MPS doesn't do
+ *  this automatically. However, MPS will provide some help along the way.
+ *
+ *  To construct a training graph from a complete graph of inference MPSNNFilterNodes,
+ *  append a MPSNNLossNode to calculate the loss function for the inference pass. This
+ *  produces the first gradient MPSNNImageNode as its image result node. Next, walk
+ *  backwards up the graph adding gradient conjugate operations for each node in the
+ *  preceding inference section. For example, for a MPSCNNConvolutionNode, add a
+ *  MPSCNNConvolutionGradientNode.  This is most easily done using
+ *  [MPSNNFilterNode gradientFilterWithSources:] as you go. The gradient image result
+ *  from each MPSNNGradientFilterNode serves as the gradient input to the next one. Most
+ *  of the wiring up of image and state nodes will be done automatically for you, along
+ *  with the copying of various node properties. You need only mirror the topology
+ *  of MPSNNFilterNodes and MPSNNImageNodes with MPSNNGradientFilterNodes and
+ *  gradient MPSNNImageNodes on the way back up.
+ *
+ *  The loss data is passed to the graph at -encode time in a MPSNNLossGradientState
+ *  object. As typically there is only one state object passed in to a training graph,
+ *  you probably won't need to invest much in MPSHandles to disambiguate inputs here.
+ *  The images are passed in as the image argument. Training is generally done in batches
+ *  of images, so these will actually be passed in as MPSImageBatch and MPSNNStateBatch
+ *  instead. If you want to configure the node corresponding to this MPSNNLossGradientState
+ *  object, you can get it from the MPSNNLossNode.
+ *
+ *  The weight updates are handled through new callbacks into the MPSCNNConvolutionDataSource
+ *  and MPSCNNBatchNormalizationDataSource protocols. You will be handed gradients and
+ *  old weights and will be expected to calculate the new weights based on these.
+ *  You can add a metal command buffer completion callback at this time to save these to
+ *  the disk to mark your progress, if you like. Most updates happen on the GPU. 
+ *  Typically, your Application will use the same data source for both the MPSNNFilterNode
+ *  forward inference pass and the conjugate MPSNNGradientFilterNode pass. The gradient pass
+ *  will trigger weight updates. These will be applied to both nodes, provided that they use
+ *  the same data source.
+ *
+ *  If necessary, appropriate -init methods are provided that allow you to insert
+ *  differently configured nodes if you want to do something unusual instead. To manually
+ *  configure such, each MPSNNGradientFilterNode will consume a MPSNNGradientState node that
+ *  records MPSNNFilterNode settings at the time it was run. The MPSNNGradientFilterNode
+ *  will also need to see the image node used as input to the inference MPSNNFilterNode.
+ *  Finally, there is the input gradient calculated by the previous MPSNNGradientFilterNode
+ *  in the chain. These are all passed to the MPSNNGradientFilterNode when it is created.
+ *  If there are any configurable properties on the MPSNNFilterNode, these need to be copied
+ *  to the MPSNNGradientFilterNode as well. This complexity is handled for you in
+ *  [MPSNNFilterNode gradientFilterWithSources:], so it is recommended that when possible,
+ *  you use that instead to help make sure everything is wired up correctly.
+ *
  *  @section release_notes   MPS Release Notes
  *  @subsection macosX_13_4    macOS X.13.4
  *  A preview for neural network training support is provided in macOS X.13.4.
@@ -1137,8 +1189,9 @@
  *  older, easily recognized version such as 10.11 to ensure that
  *  MACOSX_DEPLOYMENT_TARGET appears in your project.pbxproj. Then, use a text
  *  editor to adjust the value to 10.13.4 manually.  The availability versioning
- *  will be revised upward to the first major release where binary compatibility
- *  is guaranteed and the usual means will function as intended.
+ *  will be revised upward to the first major release when binary compatibility
+ *  is guaranteed and the usual means of choosing a minimum OS revision will
+ *  function as intended in Xcode.
  */
 
 #ifdef __cplusplus

```