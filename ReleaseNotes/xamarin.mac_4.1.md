# Xamarin.Mac 4.1
Last Update: 01/03/2018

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

* The latest features and API requires Xcode 9.1 and the bundled macOS SDKs;
* Apple Xcode 9.1 requires a Mac running macOS 10.12.6 (Sierra) or newer;

### Feedback

Your feedback is important to us. If there are any problems with this release, check the [Xamarin.Mac Forums](https://forums.xamarin.com/categories/mac) and [Xamarin Bugzilla Tracker](https://bugzilla.xamarin.com/query.cgi) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/mac) and [report an issue](https://bugzilla.xamarin.com/enter_bug.cgi?product=Xamarin.Mac).

### Release History

This version Xamarin.Mac correspond to our **15.6** (`d15-6`) milestone.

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
* [51263](https://bugzilla.xamarin.com/show_bug.cgi?id=51263) -  [corefoundation] Fix CFMessagePort crash when returning data from callback
* [51343](https://bugzilla.xamarin.com/show_bug.cgi?id=51343) -  [appkit] validateMenuItem not called for menu items with c# events for the action
* [59537](https://bugzilla.xamarin.com/show_bug.cgi?id=59537) -  [coreanimation] CATextLayer.Alignment\* strings should be CATextLayerAlignment enum / type
* [59635](https://bugzilla.xamarin.com/show_bug.cgi?id=59635) -  [appkit] Window.Toolbar cannot be set to null
* [59647](https://bugzilla.xamarin.com/show_bug.cgi?id=59647) -  [mmp] Release mode AOT should delete dSYM files
* [59911](https://bugzilla.xamarin.com/show_bug.cgi?id=59911) -  [AudioToolbox] Handle is not initialized when trying to create instance of InputAudioQueue
* [59994](https://bugzilla.xamarin.com/show_bug.cgi?id=59994) -  [runtime] Deadlock in the runtime when the GC runs and the XI runtime is releasing managed refs
* [60233](https://bugzilla.xamarin.com/show_bug.cgi?id=60233) -  [runtime] Assertion in dynamic-image.c
* [60277](https://bugzilla.xamarin.com/show_bug.cgi?id=60277) -  [mmp] Fix broken debugging in cases due to stale symbols
* [60294](https://bugzilla.xamarin.com/show_bug.cgi?id=60294) -  [mmp] Add registrar option to help
* [60416](https://bugzilla.xamarin.com/show_bug.cgi?id=60416) -  [appkit] NSCollectionView.ValidateDrop should use 'ref', not 'out'.
* [61101](https://bugzilla.xamarin.com/show_bug.cgi?id=61101) -  NSView.LocationInView does not accept null
* [60935](https://bugzilla.xamarin.com/show_bug.cgi?id=60935) -  NSGestureRecognizer.State binding incorrect causing issues with custom recognizers
* [60821](https://bugzilla.xamarin.com/show_bug.cgi?id=60821) -  ArgumentNullException due to wrong binding in NSWorkspace.SharedWorkspace.OpenFile
* [60377](https://bugzilla.xamarin.com/show_bug.cgi?id=60377) -  MSBuild is getting confused by similar provisioning profiles
* [60545](https://bugzilla.xamarin.com/show_bug.cgi?id=60545) -  Multiple argument generic with contravariant interface as an argument causes MissingMethodException.
* [60771](https://bugzilla.xamarin.com/show_bug.cgi?id=60771) -  Attempting to JIT compile method 'System.Runtime.CompilerServices.Unsafe:Add (byte&,int)' while running in aot-only mode




<!---
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
-->

### Breaking Changes
<!---
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}
-->
### Integrated Mono Features/Fixes

Xamarin.Mac uses a customized runtime and base class librairies (BCL) from [Mono 5.x](https://github.com/mono/mono/commits/2017-10) ([hash](https://github.com/mono/mono/commit/hash)).

Additional information can be found in Mono [release notes](http://www.mono-project.com/docs/about-mono/releases/5.x/).

## What's New in this Release

* MMP [now](https://github.com/xamarin/xamarin-macios/commit/e8d16c925bb74636366b00b5c6603514c94af763) accepts response files for arguments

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

* [57094](https://bugzilla.xamarin.com/show_bug.cgi?id=57094) -  [generator] Improve BI1014 - include name of unsupported field and valid types
* [58243](https://bugzilla.xamarin.com/show_bug.cgi?id=58243) -  [appkit] Add NSApplicationLaunchUserNotificationKey in more obvious location
* [58251](https://bugzilla.xamarin.com/show_bug.cgi?id=58251) -  [msbuild] When looking for valid signing certificates, print out each invalid certificate and state why it's not valid
* [59186](https://bugzilla.xamarin.com/show_bug.cgi?id=59186) -  [mmp] Improve multiple MM4162 error use case by adding MM0091 error
* [58583](https://bugzilla.xamarin.com/show_bug.cgi?id=58583) -  [mmp] Improve error message when handling mixed-mode assembly references
* [60423](https://bugzilla.xamarin.com/show_bug.cgi?id=60423) -  [security] Add RequestSharedWebCredential overload.
* [60541](https://bugzilla.xamarin.com/show_bug.cgi?id=60541) -  [foundation] Expose initWithDictionary:copyItems: in NS[Mutable]Dictionary
* [57797](https://bugzilla.xamarin.com/show_bug.cgi?id=57797) -  [generator] BindAs support for array of nullable values 
* [58792](https://bugzilla.xamarin.com/show_bug.cgi?id=58792) -  [generator] Disallow the use of [Async] when the signature contains ref/out parameters
* [57804](https://bugzilla.xamarin.com/show_bug.cgi?id=57804) -  [generator] Fix slightly incorrect error message when trying to use ref/out parameters with BindAs attributes.
* [57795](https://bugzilla.xamarin.com/show_bug.cgi?id=57795) -  [generator] BindAs attribute for smart enum to multidimensional array generates code that doesn't compile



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
* [xamarin-macios](https://github.com/xamarin/xamarin-macios) branch `master`
* [mono](https://github.com/mono/mono/tree/2017-10) branch `2017-10`
