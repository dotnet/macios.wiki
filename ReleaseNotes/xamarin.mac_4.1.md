id:90876208-4f6a-4ed3-bcf4-e83ee501130f
title:Xamarin.Mac
version:4.1.0
releasedate:

<div class="note">
	<b>Master Daily Builds</b>
	This version of Xamarin.Mac will ship as part of Xamarin **dev15.6** releases.
</div>

# Xamarin.Mac 4.1
Last Update: 11/20/2017

[System Requirements](https://developer.xamarin.com/guides/cross-platform/getting_started/requirements/) | [What's New](#whats-new-in-this-release) | [Known Issues](#known-issues) | [Blogs](https://blog.xamarin.com/tag/ios/) | [Open Source](#open-source)

### Installing

<!--- !!!: For wiki -->

For daily builds install a package from our [public jenkins](https://jenkins.mono-project.com/view/Xamarin.MaciOS/job/xamarin-macios-builds-master/).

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

- The latest features and API requires Xcode 9.1 and the bundled macOS SDKs;
- Apple Xcode 9.1 requires a Mac running macOS 10.12 (Sierra) or newer;

### Feedback

Your feedback is important to us. If there are any problems with this release, check the [Xamarin.Mac Forums](https://forums.xamarin.com/categories/mac) and [Xamarin Bugzilla Tracker](https://bugzilla.xamarin.com/query.cgi) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/mac) and [report an issue](https://bugzilla.xamarin.com/enter_bug.cgi?product=Xamarin.Mac).

### Release History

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


* [32022](https://bugzilla.xamarin.com/show_bug.cgi?id=32022) -  [foundation] Fix DateTime from NSDate seconds (decimal) precision loss when converting.
* [51263](https://bugzilla.xamarin.com/show_bug.cgi?id=51263) -  Fix CFMessagePort crash when returning data from callback
* [51343](https://bugzilla.xamarin.com/show_bug.cgi?id=51343) -  validateMenuItem not called for menu items with c# events for the action
* [56501](https://bugzilla.xamarin.com/show_bug.cgi?id=56501) -  MSB6002 command-line for MTouch task is too long, > 32000 characters
* [57094](https://bugzilla.xamarin.com/show_bug.cgi?id=57094) -  Improve BI1014 - include name of unsupported field and valid types
* [58243](https://bugzilla.xamarin.com/show_bug.cgi?id=58243) -  Add NSApplicationLaunchUserNotificationKey in more obvious location
* [58251](https://bugzilla.xamarin.com/show_bug.cgi?id=58251) -  When looking for valid signing certificates, print out each invalid certificate and state why it's not valid
* [58583](https://bugzilla.xamarin.com/show_bug.cgi?id=58583) -  error MM2001: Could not link assemblies. Reason: Object reference not set to an instance of an object (mixed-mode assembly reference)
* [59186](https://bugzilla.xamarin.com/show_bug.cgi?id=59186) -  Copy mtouch MT0091 error to mmp, avoid hundred MM4162 errors
* [59537](https://bugzilla.xamarin.com/show_bug.cgi?id=59537) -  CATextLayer.Alignment\* strings should be CATextLayerAlignment enum / type
* [59635](https://bugzilla.xamarin.com/show_bug.cgi?id=59635) -  Window.Toolbar cannot be set to null
* [59647](https://bugzilla.xamarin.com/show_bug.cgi?id=59647) -  [mmp] Release mode AOT should delete dSYM files
* [59911](https://bugzilla.xamarin.com/show_bug.cgi?id=59911) -  [AudioToolbox] Handle is not initialized when trying to create instance of InputAudioQueue
* [59994](https://bugzilla.xamarin.com/show_bug.cgi?id=59994) -  Deadlock in the runtime when the GC runs and the XI runtime is releasing managed refs
* [60233](https://bugzilla.xamarin.com/show_bug.cgi?id=60233) -  Assertion in dynamic-image.c
* [60277](https://bugzilla.xamarin.com/show_bug.cgi?id=60277) -  Broken debugging in cases of mutli-level dependence and reflection (with linking)
* [60294](https://bugzilla.xamarin.com/show_bug.cgi?id=60294) -  [mmp] registrar option in mmp does not show up in help
* [60416](https://bugzilla.xamarin.com/show_bug.cgi?id=60416) -  [appkit] NSCollectionView.ValidateDrop should use 'ref', not 'out'.
* [60423](https://bugzilla.xamarin.com/show_bug.cgi?id=60423) -  [security] Add RequestSharedWebCredential overload.
* [60541](https://bugzilla.xamarin.com/show_bug.cgi?id=60541) -  Expose initWithDictionary:copyItems: in NS[Mutable]Dictionary

<!---
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
-->

### Breaking Changes
<!---
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
-->
### Integrated Mono Features/Fixes

<!---
Xamarin.Mac uses [{Mono Version}]() [{commit number}]().
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
-->

## What's New in this Release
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

This release is built upon our [open sourced SDK](https://github.com/xamarin/xamarin-macios),
using the `master` branch, and is based on Mono 5.8 (2017-10).

