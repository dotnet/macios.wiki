# Xamarin.iOS 11.9
Last Update: 12/22/2017

[System Requirements](https://developer.xamarin.com/guides/cross-platform/getting_started/requirements/) | [What's New](#whats-new-in-this-release) | [Known Issues](#known-issues) | [Blogs](https://blog.xamarin.com/tag/ios/) | [Open Source](#open-source)

### Installing

<!--- !!!: For wiki -->

For daily builds install a package from our [public jenkins](https://jenkins.mono-project.com/view/Xamarin.MaciOS/job/xamarin-macios-builds-master/) bots.

<!--- !!!: For website

{if stable}

* Visual Studio 2017 – [Visual Studio Installer](https://docs.microsoft.com/visualstudio/install/update-visual-studio)
* Visual Studio 2017 for Mac – [Stable updater channel](https://docs.microsoft.com/visualstudio/mac/update)
* Visual Studio 2015 Tools for Xamarin – [Stable updater channel](https://developer.xamarin.com/recipes/cross-platform/ide/change_updates_channel/#visualstudio)

{if preview}

* Visual Studio 2017 version 15.5 Preview – Visual Studio Preview Installer
* Visual Studio 2017 for Mac – Beta updater channel
* Visual Studio 2015 Tools for Xamarin – Beta updater channel

-->

#### Requirements

* The latest features and API requires Xcode 9.2 and the bundled iOS, tvOS and watchOS SDKs;
* Apple Xcode 9.2 requires a Mac running OSX 10.12.6 (Sierra) or newer;

### Feedback

Your feedback is important to us. If there are any problems with this release, check the [Xamarin.iOS Forums](https://forums.xamarin.com/categories/ios) and [Xamarin Bugzilla Tracker](https://bugzilla.xamarin.com/query.cgi) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/ios) and [report an issue](https://bugzilla.xamarin.com/enter_bug.cgi?product=iOS).


### Release History

This version Xamarin.iOS correspond to our **15.7** (`d15-7`) milestone.

<!---
// List out current and previous minor version History
//Example: October 9th, 2017 - Xamarin.Android 8.0.0.33
* {Month} {Day}, {Year} - {Product Name} {version}
* {Month} {Day}, {Year} - {Product Name} {version}
* {Month} {Day}, {Year} - {Product Name} {version}
-->

You can learn more about how we ship our releases in the [Visual Studio 2017 Release Rhythm](https://www.visualstudio.com/en-us/productinfo/vs2017-release-rhythm) document.

<!---
// Release details sections are listed below with the most recent release listed first. 
// Template:
## {Month} {Day}, {Year} - {Product Name} {version}
{if stable}
> This version is included in the Visual Studio 2017 version {version} release.
//Example: This version is included in the Visual Studio 2017 version 15.4 release.
//Service Releases should be depicted as {version.sr}
//Example: This version is included in the Visual Studio 2017 version 15.4.2 release.

{if preview}
> This version is included in the Visual Studio 2017 version {version + Preview (N)} release.
//Example: This version is included in the Visual Studio 2017 version 15.5 Preview 2 release.

### Issues Fixed
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
* [{DevCom Title}](https://developercommunity.visualstudio.com/)

### Breaking Changes
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
* [{DevCom Title}](https://developercommunity.visualstudio.com/)

-->

### Breaking Changes

* [PR3170:](https://github.com/xamarin/xamarin-macios/pull/3170) [metalperformanceshaders] Fix `MPSImageLanczosScale` base class. As part of the fix the `MPSImageScale.ScaleTransform` property changed to be a nullable value-type. The previous API did not work correctly, so this should not affect application being re-compiled.


### Integrated Mono Features/Fixes

Xamarin.iOS uses a customized runtime and base class librairies (BCL) from [Mono 5.11](https://github.com/mono/mono/commits/2017-10) ([hash](https://github.com/mono/mono/commit/hash)).

Additional information can be found in Mono [release notes](http://www.mono-project.com/docs/about-mono/releases/5.11/).


## What's New in this Release

* [Xamarin.Analysis Use LLVM rule](#Xamarin.Analysis_Use_LLVM_rule)

This release is built upon our [open sourced SDK](#open-source) and offers the following new features:

* Existing bindings for vImage (Accelerate) are now enabled for watchOS

### Xamarin.Analysis Use LLVM rule

We added a new rule to our project analysis tool which recommends enabling the LLVM compiler for Release|iPhone configuration. LLVM generates code that is faster to execute at the expense of build time.

As a reminder to run the rules, in Visual Studio for Mac's menu, select **Project > Run Code Analysis**.

*Note: all existing rules are documented [here](https://developer.xamarin.com/guides/ios/troubleshooting/xamarin-ios-analysis).*

## Known Issues

### Using an older Xcode version

Using an older Xcode version (than the one mentioned in the above [requirements](#Requirements)) is often possible, but some features may not be available. Also some limitations might requires workarounds, e.g.:

* The static registrar requires Xcode headers files to build applications, leading to [`MT0091`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT0091) or [`MT4109`](https://developer.xamarin.com/guides/ios/troubleshooting/mtouch-errors/#MT4109) errors if API are missing. In most cases enabling the managed linker will help (by removing the API).
* Bitcode builds (for tvOS and watchOS) can fail submission to the App Store unless an Xcode 9.0+ toolchain is used.

## API Diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick a build based on `master` and look for the **API diff** link on the left column.

## Open Source

Xamarin.iOS is based on the following open-source repositories:

* [xamarin-macios](https://github.com/xamarin/xamarin-macios) branch `master`
* [mono](https://github.com/mono/mono/tree/2017-10) branch `2017-10`