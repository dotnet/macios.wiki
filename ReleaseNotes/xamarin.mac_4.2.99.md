# Xamarin.Mac 4.2.99
Last Update: 02/15/2018

[System Requirements](https://developer.xamarin.com/guides/cross-platform/getting_started/requirements/) | [What's New](#whats-new-in-this-release) | [Known Issues](#known-issues) | [Blogs](https://blog.xamarin.com/tag/ios/) | [Open Source](#open-source)

This version of Xamarin.Mac corresponds to our xcode9.3 (xcode9.3) milestone. This is presently based on our stable d15-5 milestone, i.e. Xamarin.Mac 4.0.x.

#### Requirements

* The latest features and API requires Xcode 9.3 and the bundled macOS SDKs;
* Apple Xcode 9.3 requires a Mac running macOS 10.13.2 (High Sierra) or newer;

### Release History

This version Xamarin.Mac correspond to our **xcode9.3** (`xcode9.3`) milestone.

<!--- !!!: For website
* {Month} {Day}, {Year} - {Product Name} {version} 
* -->

You can learn more about how we ship our releases in the [Visual Studio 2017 Release Rhythm](https://www.visualstudio.com/en-us/productinfo/vs2017-release-rhythm) document.

<!--- !!!: For website
## {Month} {Day}, {Year} - {Product Name} {version}
{if stable}
> This version is included in the Visual Studio 2017 version {version} release.
//Example: This version is included in the Visual Studio 2017 version 15.4 release.
//Service Releases should be depicted as {version.sr}
//Example: This version is included in the Visual Studio 2017 version 15.4.2 release.

{if preview}
> This version is included in the Visual Studio 2017 version {version + Preview (N)} release.
//Example: This version is included in the Visual Studio 2017 version 15.5 Preview 2 release.
-->
## What's New in this Release

There were very few changes in the SDK. Beta 2 introduced **BusinessChat** for macOS (and iOS) and this will be included in a future preview.

Other changes can be seen in the [API diff](#API Diff) section of this document.

## Release History
* February 15, 2018 - Xamarin.iOS 11.6.99.33

You can learn more about how we ship our releases in the [Visual Studio 2017 Release Rhythm](https://www.visualstudio.com/en-us/productinfo/vs2017-release-rhythm) document.

## February 15, 2018 - Xamarin.iOS 11.6.99.33

This version is available as a *web preview*. It will work correctly with the current stable Visual Studio for Mac (7.3) and Visual Studio 2017 (15.5) on Windows.

## Known Issues

### Using an older Xcode version

Using an older Xcode version (than the one mentioned in the above [requirements](#requirements)) is often possible, but some features may not be available. Also, some limitations might require workarounds, e.g.:

* The static registrar requires Xcode headers files to build applications, leading to [`MT0091`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT0091) or [`MT4109`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT4109) errors if API are missing. In most cases enabling the managed linker will help (by removing the API).
* Bitcode builds (for tvOS and watchOS) can fail submission to the App Store unless an Xcode 9.0+ toolchain is used.

## API Diff

The following documents contains a complete list of the API changes since our (11.6) stable release:

* [iOS](/releases/ios/api_changes/ios_11.6.1_to_11.6.99)
* [tvOS](/releases/ios/api_changes/tvos_11.6.1_to_11.6.99)
* [watchOS](/releases/ios/api_changes/watchos_11.6.1_to_11.6.99)

### Feedback

Your feedback is important to us. If there are any problems with this release, check the [Xamarin.Mac Forums](https://forums.xamarin.com/categories/mac) and [[Xamarin Mac/iOS Github Repository](https://github.com/xamarin/xamarin-macios/issues) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/mac) and [report an issue](https://github.com/xamarin/xamarin-macios/issues/new).

## Open Source

Xamarin.Mac is based on the following open-source repositories:

* [xamarin-macios](https://github.com/xamarin/xamarin-macios) branch `xcode9.3`
* [mono](https://github.com/mono/mono/tree/2017-10) branch `d15-5-2017-06`
