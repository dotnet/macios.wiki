# Xamarin.Mac 4.2.99
Last Update: 02/15/2018

[System Requirements](https://developer.xamarin.com/guides/cross-platform/getting_started/requirements/) | [What's New](#whats-new-in-this-release) | [Known Issues](#known-issues) | [Blogs](https://blog.xamarin.com/tag/ios/) | [Open Source](#open-source)

This version of Xamarin.Mac corresponds to our xcode9.3 (xcode9.3) milestone. This is presently based on our stable d15-5 milestone, i.e. Xamarin.Mac 4.0.x.

### Installing

<!--- !!!: For wiki -->

For daily builds install a package from our [public jenkins](https://jenkins.mono-project.com/view/Xamarin.MaciOS/job/xamarin-macios-builds-xcode9.3/) bots.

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

* The latest features and API requires Xcode 9.3 and the bundled macOS SDKs;
* Apple Xcode 9.3 requires a Mac running macOS 10.13.2 (High Sierra) or newer;

### Feedback

Your feedback is important to us. If there are any problems with this release, check the [Xamarin.Mac Forums](https://forums.xamarin.com/categories/mac) and [Xamarin Bugzilla Tracker](https://bugzilla.xamarin.com/query.cgi) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/mac) and [report an issue](https://bugzilla.xamarin.com/enter_bug.cgi?product=Xamarin.Mac).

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

### Issues Fixed

<!---
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
-->

### Breaking Changes

* [PR3170:](https://github.com/xamarin/xamarin-macios/pull/3170) [metalperformanceshaders] Fix `MPSImageLanczosScale` base class. As part of the fix the `MPSImageScale.ScaleTransform` property changed to be a nullable value-type. The previous API did not work correctly, so this should not affect application being re-compiled.

### Integrated Mono Features/Fixes

Xamarin.Mac uses a customized runtime and base class librairies (BCL) from [Mono 5.x](https://github.com/mono/mono/commits/2017-10) ([hash](https://github.com/mono/mono/commit/hash)).

Additional information can be found in Mono [release notes](http://www.mono-project.com/docs/about-mono/releases/5.x/).

## What's New in this Release

* MMP [now](https://github.com/xamarin/xamarin-macios/commit/e8d16c925bb74636366b00b5c6603514c94af763) accepts response files for arguments

* CoreSpotlight.framework API have been enabled (available in High Sierra and above);
* Additional `MusicPlayer` related types in AudioToolbox.framework;
* `PHLivePhotoView` API for PhotoUI.framework;
* `SLComposeServiceViewController` in Social.framework;


<!---
// List out all new features or enhancements that were changed. Include links inline if applicable to docs, etc.
// This summary area is for a short one-liner
* [New Feature is really exciting]()
* [Another new change is awesome]()

//This detailed area is for a longer description per each item
### {Title of Feature or Change}
{Paragraph detailing the feature or change}
{Images if applicable}
{Links to docs or guides "For More on...."}
-->

## Known Issues
<!---
// These should be defined as a [KNOWN ISSUE](https://devdiv.visualstudio.com/DevDiv/_wiki?pagePath=%2FXamarin%2FPM-Team%2FRelease-Notes-Reform%2FGuide-to-Release-Notes).
### {Title}
{Paragraph detailing known issue}
{Links to respective bug or devcom item}
-->

## API Diff

This is a live document so there's no static list to link to. However our [Jenkins bots](https://jenkins.mono-project.com/job/xamarin-macios-pr-builder/) produce this information for every commit that is being built. Pick a build based on `master` and look for the **API diff** link on the left column.

## Open Source

Xamarin.Mac is based on the following open-source repositories:

* [xamarin-macios](https://github.com/xamarin/xamarin-macios) branch `xcode9.3`
* [mono](https://github.com/mono/mono/tree/2017-10) branch `d15-5-2017-06`
