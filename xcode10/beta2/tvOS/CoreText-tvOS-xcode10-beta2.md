#CoreText.framework
https://github.com/xamarin/xamarin-macios/pull/4368

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h	2018-05-31 00:10:57.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFontDescriptor.h	2018-06-14 04:59:56.000000000 -0400
@@ -259,9 +259,9 @@
 CT_EXPORT const CFStringRef kCTFontEnabledAttribute CT_AVAILABLE(macos(10.6), ios(3.2), watchos(2.0), tvos(9.0));
 
 /*!
-	@defined    kCTFontDownloadableAttribute
-	@abstract   The font downloadable state.
-	@discussion The value associated with this key is a CFBoolean.  If it is kCFBooleanTrue, CoreText attempts to download a font if necessary when matching a descriptor.
+    @defined    kCTFontDownloadableAttribute
+    @abstract   The font downloadable state.
+    @discussion The value associated with this key is a CFBoolean.  If it is kCFBooleanTrue, CoreText attempts to download a font if necessary when matching a descriptor.
 */
 CT_EXPORT const CFStringRef kCTFontDownloadableAttribute CT_AVAILABLE(macos(10.8), ios(6.0), watchos(2.0), tvos(9.0));
 
@@ -329,7 +329,7 @@
     @param      original
                 The original font descriptor reference.
 
-    @param		family
+    @param      family
                 The name of the desired family.
 
     @result     Returns a new font reference with the original traits in the given family, or NULL if none found in the system.
@@ -345,10 +345,10 @@
     @param      original
                 The original font descriptor reference.
 
-    @param		symTraitValue
+    @param      symTraitValue
                 The value of the symbolic traits. This bitfield is used to indicate the desired value for the traits specified by the symTraitMask parameter. Used in conjunction, they can allow for trait removal as well as addition.
 
-    @param		symTraitMask
+    @param      symTraitMask
                 The mask bits of the symbolic traits. This bitfield is used to indicate the traits that should be changed.
 
     @result     Returns a new font descriptor reference in the same family with the given symbolic traits, or NULL if none found in the system.
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFrame.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFrame.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFrame.h	2018-05-31 04:40:26.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFrame.h	2018-06-14 08:50:03.000000000 -0400
@@ -1,8 +1,8 @@
 /*
- *	CTFrame.h
- *	CoreText
+ *  CTFrame.h
+ *  CoreText
  *
- *	Copyright (c) 2003-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2003-2018 Apple Inc. All rights reserved.
  *
  */
  
@@ -34,8 +34,8 @@
 
 
 /*!
-	@function	CTFrameGetTypeID
-	@abstract	Returns the CFType of the frame object
+    @function   CTFrameGetTypeID
+    @abstract   Returns the CFType of the frame object
 */
 
 CFTypeID CTFrameGetTypeID( void ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -46,8 +46,8 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-    @enum		CTFrameProgression
-    @abstract	These constants specify frame progression types.
+    @enum       CTFrameProgression
+    @abstract   These constants specify frame progression types.
 
     @discussion The lines of text within a frame may be stacked for either
                 horizontal or vertical text. Values are enumerated for each
@@ -55,13 +55,13 @@
                 progression type specifying vertical text will rotate lines
                 90 degrees counterclockwise when drawing.
 
-    @constant	kCTFrameProgressionTopToBottom
+    @constant   kCTFrameProgressionTopToBottom
                 Lines are stacked top to bottom for horizontal text.
 
-    @constant	kCTFrameProgressionRightToLeft
+    @constant   kCTFrameProgressionRightToLeft
                 Lines are stacked right to left for vertical text.
 
-    @constant	kCTFrameProgressionLeftToRight
+    @constant   kCTFrameProgressionLeftToRight
                 Lines are stacked left to right for vertical text.
 */
 
@@ -73,89 +73,89 @@
 
 
 /*!
-	@const		kCTFrameProgressionAttributeName
-	@abstract	Specifies progression for a frame.
-	
-	@discussion Value must be a CFNumberRef containing a CTFrameProgression.
-				Default is kCTFrameProgressionTopToBottom. This value determines
-				the line stacking behavior for a frame and does not affect the
-				appearance of the glyphs within that frame.
+    @const      kCTFrameProgressionAttributeName
+    @abstract   Specifies progression for a frame.
+    
+    @discussion Value must be a CFNumberRef containing a CTFrameProgression.
+                Default is kCTFrameProgressionTopToBottom. This value determines
+                the line stacking behavior for a frame and does not affect the
+                appearance of the glyphs within that frame.
 
-	@seealso	CTFramesetterCreateFrame
+    @seealso    CTFramesetterCreateFrame
 */
 
 CT_EXPORT const CFStringRef kCTFrameProgressionAttributeName CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 /*!
-	@enum		CTFramePathFillRule
-	@abstract	These constants specify fill rule used by the frame.
+    @enum       CTFramePathFillRule
+    @abstract   These constants specify fill rule used by the frame.
  
-	@discussion When a path intersects with itself, the client should specify which rule to use for deciding the 
-				area of the path.
+    @discussion When a path intersects with itself, the client should specify which rule to use for deciding the 
+                area of the path.
  
-	@constant	kCTFramePathFillEvenOdd
-				Text is filled in the area that would be painted if the path were given to CGContextEOFillPath.
+    @constant   kCTFramePathFillEvenOdd
+                Text is filled in the area that would be painted if the path were given to CGContextEOFillPath.
 
-	@constant	kCTFramePathFillWindingNumber
-				Text is fill in the area that would be painted if the path were given to CGContextFillPath.
+    @constant   kCTFramePathFillWindingNumber
+                Text is fill in the area that would be painted if the path were given to CGContextFillPath.
  
  
  */
 
 typedef CF_ENUM(uint32_t, CTFramePathFillRule) {
-	kCTFramePathFillEvenOdd         = 0,
-	kCTFramePathFillWindingNumber   = 1
+    kCTFramePathFillEvenOdd         = 0,
+    kCTFramePathFillWindingNumber   = 1
 };
 
 
 /*!
-	@const		kCTFramePathFillRuleAttributeName
-	@abstract	Specifies fill rule for a frame if this attribute is used at top level of frameAttributes dictionary, or specify
-				fill rule for a clipping path if used in a dictionary contained in an array specified by kCTFrameClippingPathsAttributeName.
-				
-	@discussion Value must be a CFNumberRef containing kCTFramePathFillEvenOdd or kCTFramePathFillWindingNumber.
-				Default is kCTFramePathFillEvenOdd.
+    @const      kCTFramePathFillRuleAttributeName
+    @abstract   Specifies fill rule for a frame if this attribute is used at top level of frameAttributes dictionary, or specify
+                fill rule for a clipping path if used in a dictionary contained in an array specified by kCTFrameClippingPathsAttributeName.
+                
+    @discussion Value must be a CFNumberRef containing kCTFramePathFillEvenOdd or kCTFramePathFillWindingNumber.
+                Default is kCTFramePathFillEvenOdd.
 
-	@seealso	CTFramesetterCreateFrame
+    @seealso    CTFramesetterCreateFrame
  */
 
 CT_EXPORT const CFStringRef kCTFramePathFillRuleAttributeName CT_AVAILABLE(macos(10.7), ios(4.2), watchos(2.0), tvos(9.0));
 
 /*!
-	@const		kCTFramePathWidthAttributeName
-	@abstract	Specifies frame width if this attribute is used at top level of frameAttributes dictionary, or specify
-				clipping path width if used in a dictionary contained in an array specified by kCTFrameClippingPathsAttributeName.
+    @const      kCTFramePathWidthAttributeName
+    @abstract   Specifies frame width if this attribute is used at top level of frameAttributes dictionary, or specify
+                clipping path width if used in a dictionary contained in an array specified by kCTFrameClippingPathsAttributeName.
 
-	@discussion Value must be a CFNumberRef specifying frame width.
-				Default is zero.
+    @discussion Value must be a CFNumberRef specifying frame width.
+                Default is zero.
 
-	@seealso	CTFramesetterCreateFrame
+    @seealso    CTFramesetterCreateFrame
  */
 
 CT_EXPORT const CFStringRef kCTFramePathWidthAttributeName CT_AVAILABLE(macos(10.7), ios(4.2), watchos(2.0), tvos(9.0));
 
-	
+    
 /*!
-	@const		kCTFrameClippingPathsAttributeName
-	@abstract	Specifies array of paths to clip frame.
-	
-	@discussion Value must be a CFArrayRef containing CFDictionaryRefs or CGPathRef.  (CGPathRef is allowed on 10.8 or later.)
-				Each dictionary should have a kCTFramePathClippingPathAttributeName key-value pair, and can have a kCTFramePathFillRuleAttributeName key-value pair 
-				and kCTFramePathFillRuleAttributeName key-value pair as optional parameters.  In case of CGPathRef, default fill rule (kCTFramePathFillEvenOdd) and width (0.0) are used.
+    @const      kCTFrameClippingPathsAttributeName
+    @abstract   Specifies array of paths to clip frame.
+    
+    @discussion Value must be a CFArrayRef containing CFDictionaryRefs or CGPathRef.  (CGPathRef is allowed on 10.8 or later.)
+                Each dictionary should have a kCTFramePathClippingPathAttributeName key-value pair, and can have a kCTFramePathFillRuleAttributeName key-value pair 
+                and kCTFramePathFillRuleAttributeName key-value pair as optional parameters.  In case of CGPathRef, default fill rule (kCTFramePathFillEvenOdd) and width (0.0) are used.
 
-	@seealso	CTFramesetterCreateFrame
+    @seealso    CTFramesetterCreateFrame
 */
 
 CT_EXPORT const CFStringRef kCTFrameClippingPathsAttributeName CT_AVAILABLE(macos(10.7), ios(4.3), watchos(2.0), tvos(9.0));
 
 /*!
-	@const		kCTFramePathClippingPathAttributeName
-	@abstract	Specifies clipping path.  This attribute is valid in a dictionary contained in an array specified by kCTFrameClippingPathsAttributeName.
-				On 10.8 or later, This attribute is also valid in frameAttributes dictionary passed to CTFramesetterCreateFrame.
+    @const      kCTFramePathClippingPathAttributeName
+    @abstract   Specifies clipping path.  This attribute is valid in a dictionary contained in an array specified by kCTFrameClippingPathsAttributeName.
+                On 10.8 or later, This attribute is also valid in frameAttributes dictionary passed to CTFramesetterCreateFrame.
 
-	@discussion Value must be a CGPathRef specifying a clipping path.
+    @discussion Value must be a CGPathRef specifying a clipping path.
 
-	@seealso	kCTFrameClippingPathsAttributeName
+    @seealso    kCTFrameClippingPathsAttributeName
  */
 
 CT_EXPORT const CFStringRef kCTFramePathClippingPathAttributeName CT_AVAILABLE(macos(10.7), ios(4.3), watchos(2.0), tvos(9.0));
@@ -165,160 +165,160 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTFrameGetStringRange
-	@abstract	Returns the range of characters that were originally requested
-				to fill the frame.
-
-	@param		frame
-				The frame that you want to get the character range from.
-
-	@result		This function will return a CFRange containing the backing
-				store range of characters that were originally requested
-				to fill the frame. If the function call is not successful,
-				then an empty range will be returned.
+    @function   CTFrameGetStringRange
+    @abstract   Returns the range of characters that were originally requested
+                to fill the frame.
+
+    @param      frame
+                The frame that you want to get the character range from.
+
+    @result     This function will return a CFRange containing the backing
+                store range of characters that were originally requested
+                to fill the frame. If the function call is not successful,
+                then an empty range will be returned.
 */
 
 CFRange CTFrameGetStringRange(
-	CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTFrameGetVisibleStringRange
-	@abstract	Returns the range of characters that actually fit in the
-				frame.
+    @function   CTFrameGetVisibleStringRange
+    @abstract   Returns the range of characters that actually fit in the
+                frame.
 
-	@discussion This can be used to chain frames, as it returns the range of
-				characters that can be seen in the frame. The next frame would
-				start where this frame ends.
+    @discussion This can be used to chain frames, as it returns the range of
+                characters that can be seen in the frame. The next frame would
+                start where this frame ends.
 
-	@param		frame
-				The frame that you want to get the visible character range
-				from.
+    @param      frame
+                The frame that you want to get the visible character range
+                from.
 
-	@result		This function will return a CFRange containing the backing
-				store range of characters that fit into the frame. If the
-				function call is not successful, or if no characters fit
-				in the frame, then an empty range will be returned.
+    @result     This function will return a CFRange containing the backing
+                store range of characters that fit into the frame. If the
+                function call is not successful, or if no characters fit
+                in the frame, then an empty range will be returned.
 */
 
 CFRange CTFrameGetVisibleStringRange(
-	CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTFrameGetPath
-	@abstract	Returns the path used to create the frame.
+    @function   CTFrameGetPath
+    @abstract   Returns the path used to create the frame.
 
-	@param		frame
-				The frame that you want to obtain the path from.
+    @param      frame
+                The frame that you want to obtain the path from.
 */
 
 CGPathRef CTFrameGetPath(
-	CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTFrameGetFrameAttributes
-	@abstract	Returns the frame attributes used to create the frame.
+    @function   CTFrameGetFrameAttributes
+    @abstract   Returns the frame attributes used to create the frame.
 
-	@discussion It is possible to create a frame with an attributes dictionary
-				in order to control various aspects of the framing process.
-				These attributes are different from the ones that are used to
-				create an attributed string.
+    @discussion It is possible to create a frame with an attributes dictionary
+                in order to control various aspects of the framing process.
+                These attributes are different from the ones that are used to
+                create an attributed string.
 
-	@param		frame
-				The frame that you want to obtain the frame attributes from.
+    @param      frame
+                The frame that you want to obtain the frame attributes from.
 
-	@result		This function will return a CFDictionary containing the
-				frame attributes that were used to create the frame. If the
-				frame was created without any frame attributes, this function
-				will return NULL.
+    @result     This function will return a CFDictionary containing the
+                frame attributes that were used to create the frame. If the
+                frame was created without any frame attributes, this function
+                will return NULL.
 */
 
 CFDictionaryRef _Nullable CTFrameGetFrameAttributes(
-	CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTFrameGetLines
-	@abstract	Returns an array of lines that make up the frame.
+    @function   CTFrameGetLines
+    @abstract   Returns an array of lines that make up the frame.
 
-	@discussion This function will return an array of CTLine objects that are
-				stored in the frame. These line objects can be accessed and
-				manipulated in any way that normal line objects can be. It is
-				possible that an empty frame exists. That is, a frame in which
-				no lines exist. In this case, the returned array will have 0
-				entries.
+    @discussion This function will return an array of CTLine objects that are
+                stored in the frame. These line objects can be accessed and
+                manipulated in any way that normal line objects can be. It is
+                possible that an empty frame exists. That is, a frame in which
+                no lines exist. In this case, the returned array will have 0
+                entries.
 
-	@param		frame
-				The frame that you want to obtain the line array from.
+    @param      frame
+                The frame that you want to obtain the line array from.
 
-	@result		This function will return a CFArray object containing the
-				CTLine objects that make up the frame.
+    @result     This function will return a CFArray object containing the
+                CTLine objects that make up the frame.
 */
 
 CFArrayRef CTFrameGetLines(
-	CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFrameRef frame ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTFrameGetLineOrigins
-	@abstract	Copies a range of line origins for a frame.
+    @function   CTFrameGetLineOrigins
+    @abstract   Copies a range of line origins for a frame.
 
-	@discussion	This function will copy a range of CGPoint structures. Each
-				CGPoint is the origin of the corresponding line in the array of
-				lines returned by CTFrameGetLines, relative to the origin of the
-				frame's path. The maximum number of line origins returned by
-				this function is the count of the array of lines.
-
-	@param		frame
-				The frame that you want to obtain the line origin array from.
-
-	@param		range
-				The range of line origins you wish to copy. If the length of the
-				range is set to 0, then the copy operation will continue from
-				the range's start index to the last line origin.
-
-	@param		origins
-				The buffer to which the origins will be copied. The buffer must
-				have at least as many elements as specified by range's length.
-				When using the origins to calculate measurements for a frame's
-				contents, remember that line origins do not always correspond to
-				line metrics; paragraph style settings can affect line origins,
-				for one. The overall typographic bounds of a frame may generally
-				be calculated as the difference between the top of the frame and
-				the descent of the last line. This will obviously exclude any
-				spacing following the last line, but such spacing has no effect
-				on framesetting in the first place.
+    @discussion This function will copy a range of CGPoint structures. Each
+                CGPoint is the origin of the corresponding line in the array of
+                lines returned by CTFrameGetLines, relative to the origin of the
+                frame's path. The maximum number of line origins returned by
+                this function is the count of the array of lines.
+
+    @param      frame
+                The frame that you want to obtain the line origin array from.
+
+    @param      range
+                The range of line origins you wish to copy. If the length of the
+                range is set to 0, then the copy operation will continue from
+                the range's start index to the last line origin.
+
+    @param      origins
+                The buffer to which the origins will be copied. The buffer must
+                have at least as many elements as specified by range's length.
+                When using the origins to calculate measurements for a frame's
+                contents, remember that line origins do not always correspond to
+                line metrics; paragraph style settings can affect line origins,
+                for one. The overall typographic bounds of a frame may generally
+                be calculated as the difference between the top of the frame and
+                the descent of the last line. This will obviously exclude any
+                spacing following the last line, but such spacing has no effect
+                on framesetting in the first place.
 */
 
 void CTFrameGetLineOrigins(
-	CTFrameRef frame,
-	CFRange range,
-	CGPoint origins[_Nonnull] ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFrameRef frame,
+    CFRange range,
+    CGPoint origins[_Nonnull] ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTFrameDraw
-	@abstract	Draws an entire frame to a context.
+    @function   CTFrameDraw
+    @abstract   Draws an entire frame to a context.
 
-	@discussion This function will draw an entire frame to the context. Note
-				that this call may leave the context in any state and does not
-				flush it after the draw operation.
+    @discussion This function will draw an entire frame to the context. Note
+                that this call may leave the context in any state and does not
+                flush it after the draw operation.
 
-	@param		frame
-				The frame that you want to draw.
+    @param      frame
+                The frame that you want to draw.
 
-	@param		context
-				The context to draw the frame to.
+    @param      context
+                The context to draw the frame to.
 
-	@discussion	If both the frame and the context are valid, the frame will be
-				drawn in the context.
+    @discussion If both the frame and the context are valid, the frame will be
+                drawn in the context.
 */
 
 void CTFrameDraw(
-	CTFrameRef frame,
-	CGContextRef context ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFrameRef frame,
+    CGContextRef context ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFramesetter.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFramesetter.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFramesetter.h	2018-05-31 04:41:03.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTFramesetter.h	2018-06-14 08:49:28.000000000 -0400
@@ -1,8 +1,8 @@
 /*
- *	CTFramesetter.h
- *	CoreText
+ *  CTFramesetter.h
+ *  CoreText
  *
- *	Copyright (c) 2003-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2003-2018 Apple Inc. All rights reserved.
  *
  */
 
@@ -32,8 +32,8 @@
 
 
 /*!
-	@function	CTFramesetterGetTypeID
-	@abstract	Returns the CFType of the framesetter object
+    @function   CTFramesetterGetTypeID
+    @abstract   Returns the CFType of the framesetter object
 */
 
 CFTypeID CTFramesetterGetTypeID( void ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -44,23 +44,45 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTFramesetterCreateWithAttributedString
-	@abstract	Creates an immutable framesetter object from an attributed
-				string.
-
-	@discussion The resultant framesetter object can be used to create and
-				fill text frames with the CTFramesetterCreateFrame call.
-
-	@param		string
-				The run with which you want to construct the framesetter
-				object with.
+    @function   CTFramesetterCreateWithTypesetter
+    @abstract   Creates a framesetter directly from a typesetter.
 
-	@result		This function will return a reference to a CTFramesetter if
-				the call was successful. Otherwise, it will return NULL.
+    @discussion Each framesetter uses a typesetter internally to perform
+                line breaking and other contextual analysis based on the
+                characters in a string. This function allows use of a
+                typesetter that was constructed using specific options.
+
+    @param      typesetter
+                The typesetter to be used by the newly-created framesetter.
+
+    @result     This function will return a reference to a CTFramesetter if
+                the call was successful. Otherwise, it will return NULL.
+
+    @seealso    CTTypesetterCreateWithAttributedStringAndOptions
+*/
+
+CTFramesetterRef CTFramesetterCreateWithTypesetter(
+    CTTypesetterRef typesetter ) CT_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+
+/*!
+    @function   CTFramesetterCreateWithAttributedString
+    @abstract   Creates an immutable framesetter object from an attributed
+                string.
+
+    @discussion The resultant framesetter object can be used to create and
+                fill text frames with the CTFramesetterCreateFrame call.
+
+    @param      string
+                The run with which you want to construct the framesetter
+                object with.
+
+    @result     This function will return a reference to a CTFramesetter if
+                the call was successful. Otherwise, it will return NULL.
 */
 
 CTFramesetterRef CTFramesetterCreateWithAttributedString(
-	CFAttributedStringRef string ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CFAttributedStringRef string ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /* --------------------------------------------------------------------------- */
@@ -68,62 +90,62 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTFramesetterCreateFrame
-	@abstract	Creates an immutable frame from a framesetter.
+    @function   CTFramesetterCreateFrame
+    @abstract   Creates an immutable frame from a framesetter.
 
-	@discussion This call will create a frame full of glyphs in the shape of
-				the path provided by the "path" parameter. The framesetter
-				will continue to fill the frame until it either runs out of
-				text or it finds that text no longer fits.
-
-	@param		framesetter
-				The framesetter that will be used to create the frame.
-
-	@param		stringRange
-				The string range which the new frame will be based on. The
-				string range is a range over the string that was used to
-				create the framesetter. If the length portion of the range
-				is set to 0, then the framesetter will continue to add lines
-				until it runs out of text or space.
-
-	@param		path
-				A CGPath object that specifies the shape which the frame will
-				take on.
-
-	@param		frameAttributes
-				Additional attributes that control the frame filling process
-				can be specified here, or NULL if there are no such attributes.
-				See CTFrame.h for available attributes.
+    @discussion This call will create a frame full of glyphs in the shape of
+                the path provided by the "path" parameter. The framesetter
+                will continue to fill the frame until it either runs out of
+                text or it finds that text no longer fits.
+
+    @param      framesetter
+                The framesetter that will be used to create the frame.
+
+    @param      stringRange
+                The string range which the new frame will be based on. The
+                string range is a range over the string that was used to
+                create the framesetter. If the length portion of the range
+                is set to 0, then the framesetter will continue to add lines
+                until it runs out of text or space.
+
+    @param      path
+                A CGPath object that specifies the shape which the frame will
+                take on.
+
+    @param      frameAttributes
+                Additional attributes that control the frame filling process
+                can be specified here, or NULL if there are no such attributes.
+                See CTFrame.h for available attributes.
 
-	@result		This function will return a reference to a new CTFrame object.
+    @result     This function will return a reference to a new CTFrame object.
 */
 
 CTFrameRef CTFramesetterCreateFrame(
-	CTFramesetterRef framesetter,
-	CFRange stringRange,
-	CGPathRef path,
-	CFDictionaryRef _Nullable frameAttributes ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFramesetterRef framesetter,
+    CFRange stringRange,
+    CGPathRef path,
+    CFDictionaryRef _Nullable frameAttributes ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTFramesetterGetTypesetter
-	@abstract	Returns the typesetter object being used by the framesetter.
+    @function   CTFramesetterGetTypesetter
+    @abstract   Returns the typesetter object being used by the framesetter.
 
-	@discussion Each framesetter uses a typesetter internally to perform
-				line breaking and other contextual analysis based on the
-				characters in a string; this function returns the typesetter
-				being used by a particular framesetter if the caller would
-				like to perform other operations on that typesetter.
+    @discussion Each framesetter uses a typesetter internally to perform
+                line breaking and other contextual analysis based on the
+                characters in a string; this function returns the typesetter
+                being used by a particular framesetter if the caller would
+                like to perform other operations on that typesetter.
 
-	@param		framesetter
-				The framesetter from which a typesetter is being requested.
+    @param      framesetter
+                The framesetter from which a typesetter is being requested.
 
-	@result		This function will return a reference to a CTTypesetter
-				object, which should not be released by the caller.
+    @result     This function will return a reference to a CTTypesetter
+                object, which should not be released by the caller.
 */
 
 CTTypesetterRef CTFramesetterGetTypesetter(
-	CTFramesetterRef framesetter ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFramesetterRef framesetter ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /* --------------------------------------------------------------------------- */
@@ -131,44 +153,44 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTFramesetterSuggestFrameSizeWithConstraints
-	@abstract	Determines the frame size needed for a string range.
+    @function   CTFramesetterSuggestFrameSizeWithConstraints
+    @abstract   Determines the frame size needed for a string range.
 
-	@discussion	This function may be used to determine how much space is needed
-				to display a string, optionally by constraining the space along
-				either dimension.
-
-	@param		framesetter
-				The framesetter that will be used for measuring the frame size.
-
-	@param		stringRange
-				The string range to which the frame size will apply. The
-				string range is a range over the string that was used to
-				create the framesetter. If the length portion of the range
-				is set to 0, then the framesetter will continue to add lines
-				until it runs out of text or space.
-
-	@param		frameAttributes
-				Additional attributes that control the frame filling process
-				can be specified here, or NULL if there are no such attributes.
-
-	@param		constraints
-				The width and height to which the frame size will be constrained,
-				A value of CGFLOAT_MAX for either dimension indicates that it
-				should be treated as unconstrained.
+    @discussion This function may be used to determine how much space is needed
+                to display a string, optionally by constraining the space along
+                either dimension.
+
+    @param      framesetter
+                The framesetter that will be used for measuring the frame size.
+
+    @param      stringRange
+                The string range to which the frame size will apply. The
+                string range is a range over the string that was used to
+                create the framesetter. If the length portion of the range
+                is set to 0, then the framesetter will continue to add lines
+                until it runs out of text or space.
+
+    @param      frameAttributes
+                Additional attributes that control the frame filling process
+                can be specified here, or NULL if there are no such attributes.
+
+    @param      constraints
+                The width and height to which the frame size will be constrained,
+                A value of CGFLOAT_MAX for either dimension indicates that it
+                should be treated as unconstrained.
 
-	@param		fitRange
-				The range of the string that actually fit in the constrained size.
+    @param      fitRange
+                The range of the string that actually fit in the constrained size.
 
-	@result		The actual dimensions for the given string range and constraints.
+    @result     The actual dimensions for the given string range and constraints.
 */
 
 CGSize CTFramesetterSuggestFrameSizeWithConstraints(
-	CTFramesetterRef framesetter,
-	CFRange stringRange,
-	CFDictionaryRef _Nullable frameAttributes,
-	CGSize constraints,
-	CFRange * _Nullable fitRange ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTFramesetterRef framesetter,
+    CFRange stringRange,
+    CFDictionaryRef _Nullable frameAttributes,
+    CGSize constraints,
+    CFRange * _Nullable fitRange ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h	2018-05-31 00:10:57.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTGlyphInfo.h	2018-06-14 00:57:11.000000000 -0400
@@ -1,8 +1,8 @@
 /*
- *	CTGlyphInfo.h
- *	CoreText
+ *  CTGlyphInfo.h
+ *  CoreText
  *
- *	Copyright (c) 2006-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2006-2018 Apple Inc. All rights reserved.
  *
  */
 
@@ -34,8 +34,8 @@
 #endif
 
 /*!
-	@function	CTGlyphInfoGetTypeID
-	@abstract	Returns the CFType of the glyph info object
+    @function   CTGlyphInfoGetTypeID
+    @abstract   Returns the CFType of the glyph info object
 */
 
 CFTypeID CTGlyphInfoGetTypeID( void ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -46,48 +46,48 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@enum		CTCharacterCollection
-	@abstract	These constants specify character collections.
+    @enum       CTCharacterCollection
+    @abstract   These constants specify character collections.
 
-	@constant	kCTCharacterCollectionIdentityMapping
-				Indicates that the character identifier is equal to the CGGlyph
-				glyph index.
+    @constant   kCTCharacterCollectionIdentityMapping
+                Indicates that the character identifier is equal to the CGGlyph
+                glyph index.
 
-	@constant	kCTCharacterCollectionAdobeCNS1
-				Indicates the Adobe-CNS1 mapping.
+    @constant   kCTCharacterCollectionAdobeCNS1
+                Indicates the Adobe-CNS1 mapping.
 
-	@constant	kCTCharacterCollectionAdobeGB1
-				Indicates the Adobe-GB1 mapping.
+    @constant   kCTCharacterCollectionAdobeGB1
+                Indicates the Adobe-GB1 mapping.
 
-	@constant	kCTCharacterCollectionAdobeJapan1
-				Indicates the Adobe-Japan1 mapping.
+    @constant   kCTCharacterCollectionAdobeJapan1
+                Indicates the Adobe-Japan1 mapping.
 
-	@constant	kCTCharacterCollectionAdobeJapan2
-				Indicates the Adobe-Japan2 mapping.
+    @constant   kCTCharacterCollectionAdobeJapan2
+                Indicates the Adobe-Japan2 mapping.
 
-	@constant	kCTCharacterCollectionAdobeKorea1
-				Indicates the Adobe-Korea1 mapping.
+    @constant   kCTCharacterCollectionAdobeKorea1
+                Indicates the Adobe-Korea1 mapping.
 */
 
 typedef CF_ENUM(uint16_t, CTCharacterCollection) {
-	kCTCharacterCollectionIdentityMapping = 0,
-	kCTCharacterCollectionAdobeCNS1       = 1,
-	kCTCharacterCollectionAdobeGB1        = 2,
-	kCTCharacterCollectionAdobeJapan1     = 3,
-	kCTCharacterCollectionAdobeJapan2     = 4,
-	kCTCharacterCollectionAdobeKorea1     = 5,
+    kCTCharacterCollectionIdentityMapping = 0,
+    kCTCharacterCollectionAdobeCNS1       = 1,
+    kCTCharacterCollectionAdobeGB1        = 2,
+    kCTCharacterCollectionAdobeJapan1     = 3,
+    kCTCharacterCollectionAdobeJapan2     = 4,
+    kCTCharacterCollectionAdobeKorea1     = 5,
 
-	kCTIdentityMappingCharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
+    kCTIdentityMappingCharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
         = kCTCharacterCollectionIdentityMapping,
-	kCTAdobeCNS1CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
+    kCTAdobeCNS1CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
         = kCTCharacterCollectionAdobeCNS1,
-	kCTAdobeGB1CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
+    kCTAdobeGB1CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
         = kCTCharacterCollectionAdobeGB1,
-	kCTAdobeJapan1CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
+    kCTAdobeJapan1CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
         = kCTCharacterCollectionAdobeJapan1,
-	kCTAdobeJapan2CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
+    kCTAdobeJapan2CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
         = kCTCharacterCollectionAdobeJapan2,
-	kCTAdobeKorea1CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
+    kCTAdobeKorea1CharacterCollection CT_ENUM_DEPRECATED("Deprecated", macos(10.5, 10.11), ios(3.2, 9.0)) CT_ENUM_UNAVAILABLE(watchos, tvos)
         = kCTCharacterCollectionAdobeKorea1
 };
 
@@ -97,81 +97,81 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTGlyphInfoCreateWithGlyphName
-	@abstract	Creates an immutable glyph info object.
+    @function   CTGlyphInfoCreateWithGlyphName
+    @abstract   Creates an immutable glyph info object.
 
-	@discussion This function creates an immutable glyph info object for a glyph
-				name such as "copyright" and a specified font.
+    @discussion This function creates an immutable glyph info object for a glyph
+                name such as "copyright" and a specified font.
 
-	@param		glyphName
-				The name of the glyph.
+    @param      glyphName
+                The name of the glyph.
 
-	@param		font
-				The font to be associated with the returned CTGlyphInfo object.
+    @param      font
+                The font to be associated with the returned CTGlyphInfo object.
 
-	@param		baseString
-				The part of the string the returned object is intended
-				to override.
+    @param      baseString
+                The part of the string the returned object is intended
+                to override.
 
-	@result		This function will return a reference to a CTGlyphInfo object.
+    @result     This function will return a reference to a CTGlyphInfo object.
 */
 
 CTGlyphInfoRef CTGlyphInfoCreateWithGlyphName(
-	CFStringRef glyphName,
-	CTFontRef font,
-	CFStringRef baseString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CFStringRef glyphName,
+    CTFontRef font,
+    CFStringRef baseString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTGlyphInfoCreateWithGlyph
-	@abstract	Creates an immutable glyph info object.
+    @function   CTGlyphInfoCreateWithGlyph
+    @abstract   Creates an immutable glyph info object.
 
-	@discussion This function creates an immutable glyph info object for a glyph
-				index and a specified font.
+    @discussion This function creates an immutable glyph info object for a glyph
+                index and a specified font.
 
-	@param		glyph
-				The glyph identifier.
+    @param      glyph
+                The glyph identifier.
 
-	@param		font
-				The font to be associated with the returned CTGlyphInfo object.
+    @param      font
+                The font to be associated with the returned CTGlyphInfo object.
 
-	@param		baseString
-				The part of the string the returned object is intended
-				to override.
+    @param      baseString
+                The part of the string the returned object is intended
+                to override.
 
-	@result		This function will return a reference to a CTGlyphInfo object.
+    @result     This function will return a reference to a CTGlyphInfo object.
 */
 
 CTGlyphInfoRef CTGlyphInfoCreateWithGlyph(
-	CGGlyph glyph,
-	CTFontRef font,
-	CFStringRef baseString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CGGlyph glyph,
+    CTFontRef font,
+    CFStringRef baseString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTGlyphInfoCreateWithCharacterIdentifier
-	@abstract	Creates an immutable glyph info object.
+    @function   CTGlyphInfoCreateWithCharacterIdentifier
+    @abstract   Creates an immutable glyph info object.
 
-	@discussion This function creates an immutable glyph info object for a
-				character identifier and a character collection.
+    @discussion This function creates an immutable glyph info object for a
+                character identifier and a character collection.
 
-	@param		cid
-				A character identifier.
+    @param      cid
+                A character identifier.
 
-	@param		collection
-				A character collection identifier.
+    @param      collection
+                A character collection identifier.
 
-	@param		baseString
-				The part of the string the returned object is intended
-				to override.
+    @param      baseString
+                The part of the string the returned object is intended
+                to override.
 
-	@result		This function will return a reference to a CTGlyphInfo object.
+    @result     This function will return a reference to a CTGlyphInfo object.
 */
 
 CTGlyphInfoRef CTGlyphInfoCreateWithCharacterIdentifier(
-	CGFontIndex cid,
-	CTCharacterCollection collection,
-	CFStringRef baseString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CGFontIndex cid,
+    CTCharacterCollection collection,
+    CFStringRef baseString ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /* --------------------------------------------------------------------------- */
@@ -179,57 +179,57 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTGlyphInfoGetGlyphName
-	@abstract	Gets the glyph name for a glyph info, if applicable.
+    @function   CTGlyphInfoGetGlyphName
+    @abstract   Gets the glyph name for a glyph info, if applicable.
 
-	@discussion This function will return the glyph name.
+    @discussion This function will return the glyph name.
 
-	@param		glyphInfo
-				The glyph info for which you would like the glyph name.
+    @param      glyphInfo
+                The glyph info for which you would like the glyph name.
 
-	@result		If the glyph info object was created with a glyph name, it will
-				be returned. Otherwise, this function will return NULL.
+    @result     If the glyph info object was created with a glyph name, it will
+                be returned. Otherwise, this function will return NULL.
 */
 
 CFStringRef _Nullable CTGlyphInfoGetGlyphName(
-	CTGlyphInfoRef glyphInfo ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTGlyphInfoRef glyphInfo ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTGlyphInfoGetCharacterIdentifier
-	@abstract	Gets the character identifier for a glyph info.
+    @function   CTGlyphInfoGetCharacterIdentifier
+    @abstract   Gets the character identifier for a glyph info.
 
-	@discussion This function will return the character identifier.
+    @discussion This function will return the character identifier.
 
-	@param		glyphInfo
-				The glyph info for which you would like the character identifier.
+    @param      glyphInfo
+                The glyph info for which you would like the character identifier.
 
-	@result		If the glyph info object was created with a character identifier,
-				it will be returned. Otherwise, this function will return 0.
+    @result     If the glyph info object was created with a character identifier,
+                it will be returned. Otherwise, this function will return 0.
 */
 
 CGFontIndex CTGlyphInfoGetCharacterIdentifier(
-	CTGlyphInfoRef glyphInfo ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTGlyphInfoRef glyphInfo ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTGlyphInfoGetCharacterCollection
-	@abstract	Gets the character collection for a glyph info.
+    @function   CTGlyphInfoGetCharacterCollection
+    @abstract   Gets the character collection for a glyph info.
 
-	@discussion This function will return the character collection. If the glyph
-				info object was created with a glyph name or a glyph index, its
-				character collection will be
-				kCTIdentityMappingCharacterCollection.
+    @discussion This function will return the character collection. If the glyph
+                info object was created with a glyph name or a glyph index, its
+                character collection will be
+                kCTIdentityMappingCharacterCollection.
 
-	@param		glyphInfo
-				The glyph info for which you would like the character collection.
+    @param      glyphInfo
+                The glyph info for which you would like the character collection.
 
-	@result		This function will return the character collection of the given
-				glyph info.
+    @result     This function will return the character collection of the given
+                glyph info.
 */
 
 CTCharacterCollection CTGlyphInfoGetCharacterCollection(
-	CTGlyphInfoRef glyphInfo ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTGlyphInfoRef glyphInfo ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRunDelegate.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRunDelegate.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRunDelegate.h	2018-05-31 04:39:43.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTRunDelegate.h	2018-06-14 00:57:11.000000000 -0400
@@ -1,8 +1,8 @@
 /*
- *	CTRunDelegate.h
- *	CoreText
+ *  CTRunDelegate.h
+ *  CoreText
  *
- *	Copyright (c) 2006-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2006-2018 Apple Inc. All rights reserved.
  *
  */
 
@@ -22,8 +22,8 @@
 typedef const struct CF_BRIDGED_TYPE(id) __CTRunDelegate * CTRunDelegateRef;
 
 /*!
-	@function	CTRunDelegateGetTypeID
-	@abstract	Returns the CFType of CTRunDelegate objects.
+    @function   CTRunDelegateGetTypeID
+    @abstract   Returns the CFType of CTRunDelegate objects.
 */
 
 CFTypeID CTRunDelegateGetTypeID( void ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -34,101 +34,101 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@typedef	CTRunDelegateDeallocateCallback
-	@abstract	The callback invoked when a CTRunDelegate is deallocated.
-	
-	@param		refCon
-				The value supplied to CTRunDelegateCreate.
+    @typedef    CTRunDelegateDeallocateCallback
+    @abstract   The callback invoked when a CTRunDelegate is deallocated.
+    
+    @param      refCon
+                The value supplied to CTRunDelegateCreate.
 */
 
 typedef void (*CTRunDelegateDeallocateCallback) (
-	void * refCon );
+    void * refCon );
 
 /*!
-	@typedef	CTRunDelegateGetAscentCallback
-	@abstract	The callback used to determine typographic ascent.
-	
-	@param		refCon
-				The value supplied to CTRunDelegateCreate.
-				
-	@result		A CGFloat value indicating the typographic ascent of glyphs to
-				which a run delegate pertains.
+    @typedef    CTRunDelegateGetAscentCallback
+    @abstract   The callback used to determine typographic ascent.
+    
+    @param      refCon
+                The value supplied to CTRunDelegateCreate.
+                
+    @result     A CGFloat value indicating the typographic ascent of glyphs to
+                which a run delegate pertains.
 */
 
 typedef CGFloat (*CTRunDelegateGetAscentCallback) (
-	void * refCon );
+    void * refCon );
 
 /*!
-	@typedef	CTRunDelegateGetDescentCallback
-	@abstract	The callback used to determine typographic descent.
-	
-	@param		refCon
-				The value supplied to CTRunDelegateCreate.
-				
-	@result		A CGFloat value indicating the typographic descent of glyphs to
-				which a run delegate pertains.
+    @typedef    CTRunDelegateGetDescentCallback
+    @abstract   The callback used to determine typographic descent.
+    
+    @param      refCon
+                The value supplied to CTRunDelegateCreate.
+                
+    @result     A CGFloat value indicating the typographic descent of glyphs to
+                which a run delegate pertains.
 */
 
 typedef CGFloat (*CTRunDelegateGetDescentCallback) (
-	void * refCon );
+    void * refCon );
 
 /*!
-	@typedef	CTRunDelegateGetWidthCallback
-	@abstract	The callback used to determine width.
-	
-	@param		refCon
-				The value supplied to CTRunDelegateCreate.
-				
-	@result		A CGFloat value indicating the width of glyphs to which a run
-				delegate pertains. A value of 0.0 indicates that the glyphs
-				should not be drawn.
+    @typedef    CTRunDelegateGetWidthCallback
+    @abstract   The callback used to determine width.
+    
+    @param      refCon
+                The value supplied to CTRunDelegateCreate.
+                
+    @result     A CGFloat value indicating the width of glyphs to which a run
+                delegate pertains. A value of 0.0 indicates that the glyphs
+                should not be drawn.
 */
 
 typedef CGFloat (*CTRunDelegateGetWidthCallback) (
-	void * refCon );
+    void * refCon );
 
 /*!
-	@typedef	CTRunDelegateCallbacks
-	@abstract	Structure containing the callbacks of a CTRunDelegate.
-	
-	@discussion These callbacks are provided by the owner of a run delegate and
-				are used to modify glyph metrics during layout. The values
-				returned by a delegate are applied to each glyph in the run(s)
-				corresponding to the attribute containing that delegate.
-				
-	@field		version
-				The version number of the callbacks being passed in as a
-				parameter to CTRunDelegateCreate. This field should always 
-				be set to kCTRunDelegateCurrentVersion.
-				
-	@field		dealloc
-				The callback used when a CTRunDelegate's retain count reaches
-				0 and the CTRunDelegate is deallocated. This callback may be
-				NULL.
-				
-	@field		getAscent
-				The callback used to indicate the ascent of the
-				CTRunDelegate. This callback may be NULL, which is equivalent
-				to a getAscent callback that always returns 0.
-				
-	@field		getDescent
-				The callback used to indicate the descent of the
-				CTRunDelegate. This callback may be NULL, which is equivalent
-				to a getDescent callback that always returns 0.
-				
-	@field		getWidth
-				The callback used to indicate the width of the
-				CTRunDelegate. This callback may be NULL, which is equivalent
-				to a getWidth callback that always returns 0.
+    @typedef    CTRunDelegateCallbacks
+    @abstract   Structure containing the callbacks of a CTRunDelegate.
+    
+    @discussion These callbacks are provided by the owner of a run delegate and
+                are used to modify glyph metrics during layout. The values
+                returned by a delegate are applied to each glyph in the run(s)
+                corresponding to the attribute containing that delegate.
+                
+    @field      version
+                The version number of the callbacks being passed in as a
+                parameter to CTRunDelegateCreate. This field should always 
+                be set to kCTRunDelegateCurrentVersion.
+                
+    @field      dealloc
+                The callback used when a CTRunDelegate's retain count reaches
+                0 and the CTRunDelegate is deallocated. This callback may be
+                NULL.
+                
+    @field      getAscent
+                The callback used to indicate the ascent of the
+                CTRunDelegate. This callback may be NULL, which is equivalent
+                to a getAscent callback that always returns 0.
+                
+    @field      getDescent
+                The callback used to indicate the descent of the
+                CTRunDelegate. This callback may be NULL, which is equivalent
+                to a getDescent callback that always returns 0.
+                
+    @field      getWidth
+                The callback used to indicate the width of the
+                CTRunDelegate. This callback may be NULL, which is equivalent
+                to a getWidth callback that always returns 0.
 */
 
 typedef struct
 {
-	CFIndex							version;
-	CTRunDelegateDeallocateCallback	dealloc;
-	CTRunDelegateGetAscentCallback	getAscent;
-	CTRunDelegateGetDescentCallback	getDescent;
-	CTRunDelegateGetWidthCallback	getWidth;
+    CFIndex                         version;
+    CTRunDelegateDeallocateCallback dealloc;
+    CTRunDelegateGetAscentCallback  getAscent;
+    CTRunDelegateGetDescentCallback getDescent;
+    CTRunDelegateGetWidthCallback   getWidth;
 } CTRunDelegateCallbacks;
 
 /* --------------------------------------------------------------------------- */
@@ -136,13 +136,13 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@enum		Run Delegate Versions
-	@discussion Set version field of CTRunDelegateCallbacks to kCTRunDelegateCurrentVersion
-				when calling CTRunDelegateCreate.
+    @enum       Run Delegate Versions
+    @discussion Set version field of CTRunDelegateCallbacks to kCTRunDelegateCurrentVersion
+                when calling CTRunDelegateCreate.
  */
 enum {
-	kCTRunDelegateVersion1 = 1,
-	kCTRunDelegateCurrentVersion = kCTRunDelegateVersion1
+    kCTRunDelegateVersion1 = 1,
+    kCTRunDelegateCurrentVersion = kCTRunDelegateVersion1
 };
 
 /* --------------------------------------------------------------------------- */
@@ -150,24 +150,24 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTRunDelegateCreate
-	@abstract	Creates an immutable instance of a run delegate.
+    @function   CTRunDelegateCreate
+    @abstract   Creates an immutable instance of a run delegate.
 
-	@discussion This function creates an immutable instance of a run delegate
-				that can be used for reserving space in a line or for eliding the
-				glyphs for a range of text altogether. 
-				
-	@param		callbacks
-				The callbacks for this run delegate.
-				
-	@result		If run delegate creation was successful, this function will
-				return a valid reference to an immutable CTRunDelegate
-				object. Otherwise, this function will return NULL.
+    @discussion This function creates an immutable instance of a run delegate
+                that can be used for reserving space in a line or for eliding the
+                glyphs for a range of text altogether. 
+                
+    @param      callbacks
+                The callbacks for this run delegate.
+                
+    @result     If run delegate creation was successful, this function will
+                return a valid reference to an immutable CTRunDelegate
+                object. Otherwise, this function will return NULL.
 */
 
 CTRunDelegateRef _Nullable CTRunDelegateCreate(
-	const CTRunDelegateCallbacks* callbacks,
-	void * _Nullable refCon ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    const CTRunDelegateCallbacks* callbacks,
+    void * _Nullable refCon ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /* --------------------------------------------------------------------------- */
@@ -175,20 +175,20 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTRunDelegateGetRefCon
-	@abstract	Returns a run delegate's refCon value.
+    @function   CTRunDelegateGetRefCon
+    @abstract   Returns a run delegate's refCon value.
 
-	@discussion This function returns the refCon value that a run delegate was
-				created with.
-				
-	@param		runDelegate
-				The run delegate to be queried.
-				
-	@result		The refCon value of the supplied run delegate.
+    @discussion This function returns the refCon value that a run delegate was
+                created with.
+                
+    @param      runDelegate
+                The run delegate to be queried.
+                
+    @result     The refCon value of the supplied run delegate.
 */
 
 void * CTRunDelegateGetRefCon(
-	CTRunDelegateRef runDelegate ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTRunDelegateRef runDelegate ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTTextTab.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTTextTab.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTTextTab.h	2018-05-31 04:41:03.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTTextTab.h	2018-06-14 08:50:03.000000000 -0400
@@ -1,8 +1,8 @@
 /*
- *	CTTextTab.h
- *	CoreText
+ *  CTTextTab.h
+ *  CoreText
  *
- *	Copyright (c) 2004-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2004-2018 Apple Inc. All rights reserved.
  *
  */
 
@@ -28,23 +28,23 @@
 /* --------------------------------------------------------------------------- */
 
 /* A CTTextTab represents a tab in an CTParagraphStyle object, storing an
-	alignment type and location.
+    alignment type and location.
 
-	CoreText supports four alignment types: left, center, right, and decimal.
-	These alignment types are absolute, not based on the line sweep direction
-	of text. For example, tabbed text is always positioned to the left of a
-	right-aligned tab, whether the line sweep direction is left to right or right
-	to left. A tab's location, on the other hand, is relative to the back margin.
-	A tab set at 1.5", for example, is at 1.5" from the right in right to left
-	text.
+    CoreText supports four alignment types: left, center, right, and decimal.
+    These alignment types are absolute, not based on the line sweep direction
+    of text. For example, tabbed text is always positioned to the left of a
+    right-aligned tab, whether the line sweep direction is left to right or right
+    to left. A tab's location, on the other hand, is relative to the back margin.
+    A tab set at 1.5", for example, is at 1.5" from the right in right to left
+    text.
 */
 
 typedef const struct CF_RELATED_TYPE(NSTextTab,,) __CTTextTab * CTTextTabRef;
 
 
 /*!
-	@function	CTTypesetterGetTypeID
-	@abstract	Returns the CFType of the text tab object
+    @function   CTTypesetterGetTypeID
+    @abstract   Returns the CFType of the text tab object
 */
 
 CFTypeID CTTextTabGetTypeID( void ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -55,15 +55,15 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@const		kCTTabColumnTerminatorsAttributeName
-	@abstract	Used to specify the terminating character for a tab column
+    @const      kCTTabColumnTerminatorsAttributeName
+    @abstract   Used to specify the terminating character for a tab column
 
-	@discussion The value associated with this attribute is a CFCharacterSet. The
-				character set is used to determine the terminating character for
-				a tab column. The tab and newline characters are implied even if
-				they don't exist in the character set. This attribute can be used
-				to implement decimal tabs, for instance. This attribute is
-				optional.
+    @discussion The value associated with this attribute is a CFCharacterSet. The
+                character set is used to determine the terminating character for
+                a tab column. The tab and newline characters are implied even if
+                they don't exist in the character set. This attribute can be used
+                to implement decimal tabs, for instance. This attribute is
+                optional.
 */
 
 CT_EXPORT const CFStringRef kCTTabColumnTerminatorsAttributeName CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -74,29 +74,29 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTTextTabCreate
-	@abstract	Creates and initializes a new text tab.
+    @function   CTTextTabCreate
+    @abstract   Creates and initializes a new text tab.
 
-	@param		alignment
-				The tab's alignment. This is used to determine the position of
-				text inside the tab column. This parameter must be set to a valid
-				CTTextAlignment value or this function will return NULL.
-
-	@param		location
-				The tab's ruler location, relative to the back margin.
-
-	@param		options
-				Options to pass in when the tab is created. Currently, the only
-				option available is kCTTabColumnTerminatorsAttributeName. This
-				parameter is optional and can be set to NULL if not needed.
+    @param      alignment
+                The tab's alignment. This is used to determine the position of
+                text inside the tab column. This parameter must be set to a valid
+                CTTextAlignment value or this function will return NULL.
+
+    @param      location
+                The tab's ruler location, relative to the back margin.
+
+    @param      options
+                Options to pass in when the tab is created. Currently, the only
+                option available is kCTTabColumnTerminatorsAttributeName. This
+                parameter is optional and can be set to NULL if not needed.
 
-	@result		The new CTTextTab.
+    @result     The new CTTextTab.
 */
 
 CTTextTabRef CTTextTabCreate(
-	CTTextAlignment alignment,
-	double location,
-	CFDictionaryRef _Nullable options ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTextAlignment alignment,
+    double location,
+    CFDictionaryRef _Nullable options ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /* --------------------------------------------------------------------------- */
@@ -104,46 +104,46 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTTextTabGetAlignment
-	@abstract	Returns the text alignment of the tab.
+    @function   CTTextTabGetAlignment
+    @abstract   Returns the text alignment of the tab.
 
-	@param		tab
-				The tab whose text alignment you wish to access.
+    @param      tab
+                The tab whose text alignment you wish to access.
 
-	@result		The tab's text alignment value.
+    @result     The tab's text alignment value.
 */
 
 CTTextAlignment CTTextTabGetAlignment(
-	CTTextTabRef tab ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTextTabRef tab ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTTextTabGetLocation
-	@abstract	Returns the tab's ruler location.
+    @function   CTTextTabGetLocation
+    @abstract   Returns the tab's ruler location.
 
-	@param		tab
-				The tab whose location you wish to access.
+    @param      tab
+                The tab whose location you wish to access.
 
-	@result		The tab's ruler location relative to the back margin.
+    @result     The tab's ruler location relative to the back margin.
 */
 
 double CTTextTabGetLocation(
-	CTTextTabRef tab ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTextTabRef tab ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTTextTabGetOptions
-	@abstract	Returns the dictionary of attributes associated with the tab. 
+    @function   CTTextTabGetOptions
+    @abstract   Returns the dictionary of attributes associated with the tab. 
 
-	@param		tab
-				The tab whose attributes you wish to access.
+    @param      tab
+                The tab whose attributes you wish to access.
 
-	@result		The dictionary of attributes associated with the tab or NULL if
-				no dictionary is present.
+    @result     The dictionary of attributes associated with the tab or NULL if
+                no dictionary is present.
 */
 
 CFDictionaryRef _Nullable CTTextTabGetOptions(
-	CTTextTabRef tab ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTextTabRef tab ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTTypesetter.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTTypesetter.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTTypesetter.h	2018-05-31 04:39:43.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CTTypesetter.h	2018-06-09 03:09:06.000000000 -0400
@@ -1,8 +1,8 @@
 /*
- *	CTTypesetter.h
- *	CoreText
+ *  CTTypesetter.h
+ *  CoreText
  *
- *	Copyright (c) 2003-2018 Apple Inc. All rights reserved.
+ *  Copyright (c) 2003-2018 Apple Inc. All rights reserved.
  *
  */
 
@@ -31,8 +31,8 @@
 
 
 /*!
-	@function	CTTypesetterGetTypeID
-	@abstract	Returns the CFType of the typesetter object
+    @function   CTTypesetterGetTypeID
+    @abstract   Returns the CFType of the typesetter object
 */
 
 CFTypeID CTTypesetterGetTypeID( void ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -43,24 +43,36 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@const		kCTTypesetterOptionDisableBidiProcessing
-	@abstract	Disables bidi processing.
-	@discussion	Value must be a CFBooleanRef. Default is false.
-				Normally, typesetting applies the Unicode Bidirectional
-				Algorithm as described in UAX #9. If a typesetter is created
-				with this option set to true, no directional reordering is
-				performed and any directional control characters are ignored.
+    @const      kCTTypesetterOptionAllowUnboundedLayout
+    @abstract   Allows layout requiring a potentially unbounded amount of work.
+    @discussion Value must be a CFBooleanRef. Default is false for clients linked on or after macOS 10.14 or iOS 12.
+                Proper Unicode layout of some text requires unreasonable effort;
+                unless this option is set to kCFBooleanTrue such inputs will
+                result in CTTypesetterCreateWithAttributedStringAndOptions
+                returning NULL.
+*/
+
+CT_EXPORT const CFStringRef kCTTypesetterOptionAllowUnboundedLayout CT_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
+/*!
+    @const      kCTTypesetterOptionDisableBidiProcessing
+    @abstract   Disables bidi processing.
+    @discussion Value must be a CFBooleanRef. Default is false.
+                Normally, typesetting applies the Unicode Bidirectional
+                Algorithm as described in UAX #9. If a typesetter is created
+                with this option set to true, no directional reordering is
+                performed and any directional control characters are ignored.
 */
 
 CT_EXPORT const CFStringRef kCTTypesetterOptionDisableBidiProcessing CT_DEPRECATED("Deprecated", macos(10.5, 10.8), ios(3.2, 6.0), watchos(2.0, 2.0), tvos(9.0, 9.0));
 
 /*!
-	@const		kCTTypesetterOptionForcedEmbeddingLevel
-	@abstract	Specifies the embedding level.
-	@discussion	Value must be a CFNumberRef. Default is unset. Normally,
-				typesetting applies the Unicode Bidirectional Algorithm as
-				described in UAX #9. If present, this specifies the embedding
-				level and any directional control characters are ignored.
+    @const      kCTTypesetterOptionForcedEmbeddingLevel
+    @abstract   Specifies the embedding level.
+    @discussion Value must be a CFNumberRef. Default is unset. Normally,
+                typesetting applies the Unicode Bidirectional Algorithm as
+                described in UAX #9. If present, this specifies the embedding
+                level and any directional control characters are ignored.
 */
 
 CT_EXPORT const CFStringRef kCTTypesetterOptionForcedEmbeddingLevel CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
@@ -71,47 +83,51 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTTypesetterCreateWithAttributedString
-	@abstract	Creates an immutable typesetter object using an attributed
-				string.
-
-	@discussion The resultant typesetter can be used to create lines, perform
-				line breaking, and do other contextual analysis based on the
-				characters in the string.
-
-	@param		string
-				The CFAttributedStringRef that you want to typeset. This
-				parameter must be filled in with a valid CFAttributedString.
+    @function   CTTypesetterCreateWithAttributedString
+    @abstract   Creates an immutable typesetter object using an attributed
+                string.
+
+    @discussion The resultant typesetter can be used to create lines, perform
+                line breaking, and do other contextual analysis based on the
+                characters in the string.
+
+    @param      string
+                The CFAttributedStringRef that you want to typeset. This
+                parameter must be filled in with a valid CFAttributedString.
 
-	@result		This function will return a reference to a CTTypesetter.
+    @result     This function will return a reference to a CTTypesetter.
 */
 
 CTTypesetterRef CTTypesetterCreateWithAttributedString(
-	CFAttributedStringRef string ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CFAttributedStringRef string ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTTypesetterCreateWithAttributedStringAndOptions
-	@abstract	Creates an immutable typesetter object using an attributed
-				string and a dictionary of options.
+    @function   CTTypesetterCreateWithAttributedStringAndOptions
+    @abstract   Creates an immutable typesetter object using an attributed
+                string and a dictionary of options.
 
-	@discussion The resultant typesetter can be used to create lines, perform
-				line breaking, and do other contextual analysis based on the
-				characters in the string.
+    @discussion The resultant typesetter can be used to create lines, perform
+                line breaking, and do other contextual analysis based on the
+                characters in the string.
 
-	@param		string
-				The CFAttributedStringRef that you want to typeset. This
-				parameter must be filled in with a valid CFAttributedString.
+    @param      string
+                The CFAttributedStringRef that you want to typeset. This
+                parameter must be filled in with a valid CFAttributedString.
 
-	@param		options
-				A CFDictionary of typesetter options, or NULL if there are none.
+    @param      options
+                A CFDictionary of typesetter options, or NULL if there are none.
 
-	@result		This function will return a reference to a CTTypesetter.
+    @result     This function will return either a reference to a CTTypesetter
+                or NULL if layout cannot be performed due to an attributed
+                string that would require unreasonable effort.
+
+    @seealso    kCTTypesetterOptionAllowUnboundedLayout
 */
 
-CTTypesetterRef CTTypesetterCreateWithAttributedStringAndOptions(
-	CFAttributedStringRef string,
-	CFDictionaryRef _Nullable options ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+CTTypesetterRef _Nullable CTTypesetterCreateWithAttributedStringAndOptions(
+    CFAttributedStringRef string,
+    CFDictionaryRef _Nullable options ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /* --------------------------------------------------------------------------- */
@@ -119,41 +135,42 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTTypesetterCreateLineWithOffset
-	@abstract	Creates an immutable line from the typesetter.
+    @function   CTTypesetterCreateLineWithOffset
+    @abstract   Creates an immutable line from the typesetter.
 
-	@discussion The resultant line will consist of glyphs in the correct visual
-				order, ready to draw.
+    @discussion The resultant line will consist of glyphs in the correct visual
+                order, ready to draw.
 
-	@param		typesetter
-				The typesetter which the line will come from.
+    @param      typesetter
+                The typesetter which the line will come from.
 
-	@param		stringRange
-				The string range which the line will be based on. If the length
-				portion of range is set to 0, then the typesetter will continue
-				to add glyphs to the line until it runs out of characters in the
-				string. The location and length of the range must be within the
-				bounds of the string, otherwise the call will fail.
+    @param      stringRange
+                The string range which the line will be based on. If the length
+                portion of range is set to 0, then the typesetter will continue
+                to add glyphs to the line until it runs out of characters in the
+                string. The location and length of the range must be within the
+                bounds of the string, otherwise the call will fail.
 
-	@param		offset
-				The line position offset.
+    @param      offset
+                The line position offset.
 
-	@result		This function will return a reference to a CTLine.
+    @result     This function will return a reference to a CTLine.
 */
 
 CTLineRef CTTypesetterCreateLineWithOffset(
-	CTTypesetterRef typesetter,
-	CFRange stringRange,
-	double offset ) CT_AVAILABLE(macos(10.6), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTypesetterRef typesetter,
+    CFRange stringRange,
+    double offset ) CT_AVAILABLE(macos(10.6), ios(3.2), watchos(2.0), tvos(9.0));
+
 
 /*!
-	@function	CTTypesetterCreateLine
-	@abstract	Equivalent to CTTypesetterCreateLineWithOffset with offset = 0.0.
+    @function   CTTypesetterCreateLine
+    @abstract   Equivalent to CTTypesetterCreateLineWithOffset with offset = 0.0.
 */
 
 CTLineRef CTTypesetterCreateLine(
-	CTTypesetterRef typesetter,
-	CFRange stringRange ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTypesetterRef typesetter,
+    CFRange stringRange ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /* --------------------------------------------------------------------------- */
@@ -161,95 +178,96 @@
 /* --------------------------------------------------------------------------- */
 
 /*!
-	@function	CTTypesetterSuggestLineBreakWithOffset
-	@abstract	Suggests a contextual line break point based on the width
-				provided.
+    @function   CTTypesetterSuggestLineBreakWithOffset
+    @abstract   Suggests a contextual line break point based on the width
+                provided.
 
-	@discussion The line break can be triggered either by a hard break character
-				in the stream or by filling the specified width with characters.
+    @discussion The line break can be triggered either by a hard break character
+                in the stream or by filling the specified width with characters.
 
-	@param		typesetter
-				The typesetter which the line will come from.
+    @param      typesetter
+                The typesetter which the line will come from.
 
-	@param		startIndex
-				The starting point for the line break calculations. The break
-				calculations will include the character starting at startIndex.
+    @param      startIndex
+                The starting point for the line break calculations. The break
+                calculations will include the character starting at startIndex.
 
-	@param		width
-				The requested line break width.
+    @param      width
+                The requested line break width.
 
-	@param		offset
-				The line position offset.
+    @param      offset
+                The line position offset.
 
-	@result		The value returned is a count of the characters from startIndex
-				that would cause the line break. This value returned can be used
-				to construct a character range for CTTypesetterCreateLine.
+    @result     The value returned is a count of the characters from startIndex
+                that would cause the line break. This value returned can be used
+                to construct a character range for CTTypesetterCreateLine.
 */
 
 CFIndex CTTypesetterSuggestLineBreakWithOffset(
-	CTTypesetterRef typesetter,
-	CFIndex startIndex,
-	double width,
-	double offset ) CT_AVAILABLE(macos(10.6), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTypesetterRef typesetter,
+    CFIndex startIndex,
+    double width,
+    double offset ) CT_AVAILABLE(macos(10.6), ios(3.2), watchos(2.0), tvos(9.0));
+
 
 /*!
-	@function	CTTypesetterSuggestLineBreak
-	@abstract	Equivalent to CTTypesetterSuggestLineBreakWithOffset with offset = 0.0.
+    @function   CTTypesetterSuggestLineBreak
+    @abstract   Equivalent to CTTypesetterSuggestLineBreakWithOffset with offset = 0.0.
 */
 
 CFIndex CTTypesetterSuggestLineBreak(
-	CTTypesetterRef typesetter,
-	CFIndex startIndex,
-	double width ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTypesetterRef typesetter,
+    CFIndex startIndex,
+    double width ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTTypesetterSuggestClusterBreakWithOffset
-	@abstract	Suggests a cluster line break point based on the width provided.
+    @function   CTTypesetterSuggestClusterBreakWithOffset
+    @abstract   Suggests a cluster line break point based on the width provided.
 
-	@discussion Suggests a typographic cluster line break point based on the width
-				provided. This cluster break is similar to a character break,
-				except that it will not break apart linguistic clusters. No other
-				contextual analysis will be done. This can be used by the caller
-				to implement a different line breaking scheme, such as
-				hyphenation. Note that a typographic cluster break can also be
-				triggered by a hard break character in the stream.
+    @discussion Suggests a typographic cluster line break point based on the width
+                provided. This cluster break is similar to a character break,
+                except that it will not break apart linguistic clusters. No other
+                contextual analysis will be done. This can be used by the caller
+                to implement a different line breaking scheme, such as
+                hyphenation. Note that a typographic cluster break can also be
+                triggered by a hard break character in the stream.
 
-	@param		typesetter
-				The typesetter which the line will come from.
+    @param      typesetter
+                The typesetter which the line will come from.
 
-	@param		startIndex
-				The starting point for the typographic cluster break
-				calculations. The break calculations will include the character
-				starting at startIndex.
+    @param      startIndex
+                The starting point for the typographic cluster break
+                calculations. The break calculations will include the character
+                starting at startIndex.
 
-	@param		width
-				The requested typographic cluster break width.
+    @param      width
+                The requested typographic cluster break width.
 
-	@param		offset
-				The line position offset.
+    @param      offset
+                The line position offset.
 
-	@result		The value returned is a count of the characters from startIndex
-				that would cause the cluster break. This value returned can be
-				used to construct a character range for CTTypesetterCreateLine.
+    @result     The value returned is a count of the characters from startIndex
+                that would cause the cluster break. This value returned can be
+                used to construct a character range for CTTypesetterCreateLine.
 */
 
 CFIndex CTTypesetterSuggestClusterBreakWithOffset(
-	CTTypesetterRef typesetter,
-	CFIndex startIndex,
-	double width,
-	double offset ) CT_AVAILABLE(macos(10.6), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTypesetterRef typesetter,
+    CFIndex startIndex,
+    double width,
+    double offset ) CT_AVAILABLE(macos(10.6), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 /*!
-	@function	CTTypesetterSuggestClusterBreak
-	@abstract	Equivalent to CTTypesetterSuggestClusterBreakWithOffset with offset = 0.0.
+    @function   CTTypesetterSuggestClusterBreak
+    @abstract   Equivalent to CTTypesetterSuggestClusterBreakWithOffset with offset = 0.0.
 */
 
 CFIndex CTTypesetterSuggestClusterBreak(
-	CTTypesetterRef typesetter,
-	CFIndex startIndex,
-	double width ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
+    CTTypesetterRef typesetter,
+    CFIndex startIndex,
+    double width ) CT_AVAILABLE(macos(10.5), ios(3.2), watchos(2.0), tvos(9.0));
 
 
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.apinotes	2018-05-21 23:26:40.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreText.framework/Headers/CoreText.apinotes	2018-06-09 20:01:51.000000000 -0400
@@ -64,3 +64,8 @@
     Parameters:
     - Position: 2
       Nullability: U
+# - "Version: 4", if you're in -swift-version 4 or -swift-version 3 (rdar://problem/35661627)
+- Version: 4
+  Functions:
+  - Name: CTTypesetterCreateWithAttributedStringAndOptions
+    ResultType: CTTypesetterRef _Nonnull

```