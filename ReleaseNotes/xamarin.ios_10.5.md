id:23e82b9c-09e5-428f-9aab-196687fb6ebd
title:Xamarin.iOS
version:10.5.0
releasedate:2017-02-15

<div class="note">
	<b>Master Daily Builds</b>
	This version of Xamarin.iOS will ship as part of Xamarin **dev15.1** releases.
	Some fixes might be backported into `cycle9` and released before other parts of `master` becomes public.
</div>

<div class="note">
	<b>Mono TLS Removal:</b>
	This version of Xamarin.iOS does <b>not</b> ship with the old Mono (managed) SSL/TLS provider, which
	only supported the SSLv3 and TLSv1 standards. TLS support (up to version 1.2) is provided by the 
	newer AppleTLS provider (already the default since XI 9.8 / C7).
</div>

Requirements
============

- The latest features and API requires Xcode 8.2 and the bundled iOS, tvOS and watchOS SDKs;
- Apple Xcode 8.2 requires a Mac running OSX 10.11.5 (El Capitan) or newer;

What's New
==========

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `master` branch, and include some additional IDE integratin tools.

### Memory usage and executable size improvements

We have <a href="https://github.com/xamarin/xamarin-macios/commit/7728c4cd196e605e036ecf531a8bd81072094412">reworked how managed types are registered</a> with the Objective-C runtime, improving executable size and memory usage significantly (for a sample application the executable size decreased by ~200 kb and the memory usage decreased by ~400 kb).

### Control over native optimizations of watchOS applications

We are now providing *optional* control over the `clang` compiler optimizations used to generate **bitcode**. For a basic test, changing the default `-O2` to `-Oz` (optimize for size) reduces the application size by approximatively 5%.

This option is manually passed as an additional `mtouch` argument in the project's iOS Build options:

    --llvm-opt=assembly1.dll=<optimization> --llvm-opt=assembly2.dll=<optimization>

or it's possible to change the optimizations for all assemblies at once:

    --llvm-opt=all=<optimization>

For example:

    --llvm-opt=all=-Oz
 
is what showed a 5% application size reduction.

The valid options are the same ones that `clang` accepts. Keep in mind that `clang` optimization options are vast and some are not compatible with Mono and may break the application at runtime.

### MSBuild error codes

The **7xxx** range of errors is now reserved for MSBuild errors and we started documenting the first ones. Their description include the task that generated the error as well as some troubleshooting steps when applicable. 

### Xamarin Analysis

We added a new rule to our project analysis tool which ensures that no IPA is generated in debug mode as it's only needed for distribution.

*As a reminder you can run the Xamarin Analysis rules from Xamarin Studio's menu bar by selecting Project > Run Code Analysis.*

### Binding NSValue, NSNumber and NSString to better managed types

The `[BindAs]` attribute allows binding `NSNumber`, `NSValue` and `NSString` (enums) into more accurate C# types. The attribute can be used to create nicer .NET API over the native API.

You can decorate properties and methods (on return value and parameters) with `[BindAs]` attributes. The only restriction is that your member **must not** be inside a `[Protocol]` or `[Model]` interface.

For example:

```
[return: BindAs (typeof (bool?))]
[Export ("shouldDrawAt:")]
NSNumber ShouldDraw ([BindAs (typeof (CGRect))] NSValue rect);
```

Would output:

```
[Export ("shouldDrawAt:")]
bool? ShouldDraw (CGRect rect) { ... }
```

Internally the generated code will do the required `bool?` <-> `NSNumber` and `CGRect` <-> `NSValue` conversions.

The `[BindAs]` attribute also supports arrays of `NSNumber` `NSValue` and `NSString` (enums).

For example:

```
[BindAs (typeof (CAScroll []))]
[Export ("supportedScrollModes")]
NSString [] SupportedScrollModes { get; set; }
```

Would output:

```
[Export ("supportedScrollModes")]
CAScroll [] SupportedScrollModes { get; set; }
```

`CAScroll` is a `NSString` backed enum, we will fetch the right `NSString` value and handle the type conversion.

Please see our [[BindAs] documentation](https://github.com/xamarin/xamarin-macios/blob/master/docs/website/binding_types_reference_guide.md#bindasattribute) to see supported conversion types.

### Single object strong notifications support 

When [Binding Notifications](https://developer.xamarin.com/guides/cross-platform/macios/binding/objective-c-libraries/#Binding_Notifications) we generate a nested class `MyClass.Notifications` that holds strongly typed notifications. In the past it was only possible to observe a notification posted to all objects.

```
var token = MyClass.Notifications.ObserverDidStart ((notification) => {
    Console.WriteLine ("Observed the 'DidStart' event!");
});
```

But now it is possible to observe a specific object notifications by using the provided overload. 

```
var token = MyClass.Notifications.ObserverDidStart (objectToObserve, (notification) => { 
    Console.WriteLine ("Observed the 'DidStart' event on objectToObserve!");
});
```

### mtouch warnings

We've added support for treating `mtouch` warnings as errors, as well as ignoring `mtouch` warnings.

This support is modeled after the same feature in the C# compiler, and can be
configured by passing the following options as an additional mtouch argument
in the project's iOS Build options:

* `--nowarn` will disable all warnings.
* `--nowarn:30,32` will disable the warnings MT0030 and MT0032.
* `--warnaserror` will report all warnings as errors.
* `--warnaserror:30,32` will make the warnings MT0030 and MT0032 show up as errors.


### Miscellaneous Enhancements

**Performance**

* [49087](https://bugzilla.xamarin.com/show_bug.cgi?id=49087) - [mtouch] Speed up marking types referenced in attributes
* [51298](https://bugzilla.xamarin.com/show_bug.cgi?id=51298) - [msbuild] Parallelized codesigning of *.dylibs and frameworks
* [PR1011](https://github.com/xamarin/xamarin-macios/pull/1011) - [msbuild] Do not process `mscorlib.dll` in UnpackLibraryResources

**Tools**

* [28106](https://bugzilla.xamarin.com/show_bug.cgi?id=28106) - [msbuild] Added support for `<Link>`'d ImageAsset project files
* [43165](https://bugzilla.xamarin.com/show_bug.cgi?id=43165) - [generator] Allow the use of `[Async]` attribute on [Abstract] decorated methods
* [43995](https://bugzilla.xamarin.com/show_bug.cgi?id=43995) - [generator] Support `[Sealed]` attribute on types (not just methods)
* [46285](https://bugzilla.xamarin.com/show_bug.cgi?id=46285) - [generator] Allow identical (numeric) values in smart enums
* [46292](https://bugzilla.xamarin.com/show_bug.cgi?id=46292) - [generator] Copy `[Obsolete]` attributes on smart enums
* [52241](https://bugzilla.xamarin.com/show_bug.cgi?id=52241) - [mtouch][watchos] Automatically enable bitcode if LLVM is enabled
* [PR1249](https://github.com/xamarin/xamarin-macios/pull/1249) - [generator] Optimize smart enums support to reduce the required metadata
* [PR1446](https://github.com/xamarin/xamarin-macios/pull/1446) - [generator] Remove internal `*Wrapper.ctor(IntPtr)` constructors
* [PR1557](https://github.com/xamarin/xamarin-macios/pull/1557) - [msbuild] Added `ProcessEnums` property for ObjC binding projects
* [PR1707](https://github.com/xamarin/xamarin-macios/pull/1707) - [generator] Have `[WrapAttribute]` optionally generate virtual members when `IsVirtual=true`

**API**

* [33163](https://bugzilla.xamarin.com/show_bug.cgi?id=33163) - [uikit] Add convenience constructors for `UISegmentedControl`
* [39789](https://bugzilla.xamarin.com/show_bug.cgi?id=39789) - [foundation] Add a number of missing `[Flags]` in various enums

**Better error/warnings reporting**

* [PR1174](https://github.com/xamarin/xamarin-macios/pull/1174) - [generator] Improve warning about missing `[CCallback]` or `[BlockCallback]` attributes
* [PR1188](https://github.com/xamarin/xamarin-macios/pull/1188) - [msbuild] Log warnings and errors for the ibtool --link stage as well
* [PR1507](https://github.com/xamarin/xamarin-macios/pull/1507) - [linker] Less general MT2001 errors in favor of precise (step/metadata) MT2xxx errors
* [40835](https://bugzilla.xamarin.com/show_bug.cgi?id=40835) - [mtouch] Improve enable managed linker error message (MT0091)
* [46552](https://bugzilla.xamarin.com/show_bug.cgi?id=46552) - [mtouch][watchos] Make MT2015 (invalid `HttpMessageHandler`) a warning
* [51212](https://bugzilla.xamarin.com/show_bug.cgi?id=51212) - [generator] Provide a better error than BI0000 for `TypeloadException` in NeedStret

**External Contributions**

* [PR1545](https://github.com/xamarin/xamarin-macios/pull/1545) - [msbuild] Recognize networkextension extensions (and avoid build warning)


### Bug Fixes

* [25499](https://bugzilla.xamarin.com/show_bug.cgi?id=25499) - [msbuild] Fixed EmbedMobileProvision to lookup provisions by name/uuid correctly
* [39535](https://bugzilla.xamarin.com/show_bug.cgi?id=39535) - [mtouch] Update .mdb files even if the corresponding assembly didn't change
* [46626](https://bugzilla.xamarin.com/show_bug.cgi?id=46626) - [corefoundation] Store strings in the exception data when converting `CFError` to `CFException`
* [50407](https://bugzilla.xamarin.com/show_bug.cgi?id=50407) - [foundation] Fix `NSFormatter.IsPartialStringValid`
* [51514](https://bugzilla.xamarin.com/show_bug.cgi?id=51514) - [generator] Missing `[Wrap]` from protocol/interface when parent has a `[Wrap]` itself 
* [52279](https://bugzilla.xamarin.com/show_bug.cgi?id=52279) - [corefoundation] Fix `CallbackDelegate` signature to be 32bits safe (enum)


### API diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick on based on `master` and look for the **API diff** link on the left column.