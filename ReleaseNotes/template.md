# Release Notes Template
// Double forward slash represent comments to the author for directions
// Brackets {} represent placeholders for content to be filled in
// If statements represent the context of the type of release note or issue tracking tool the team uses

# {Product Name} {version} 
Last Update: {mm/dd/yyyy}

[System Requirements](https://developer.xamarin.com/guides/cross-platform/getting_started/requirements/) | [What's New](#whats-new-in-this-release) | [Known Issues](#known-issues) | [Blogs](#release-blog) | [Open Source](#open-source)

### Installing

{if stable}
* Visual Studio 2017 – [Visual Studio Installer](https://docs.microsoft.com/visualstudio/install/update-visual-studio)
* Visual Studio 2017 for Mac – [Stable updater channel](https://docs.microsoft.com/visualstudio/mac/update)
* Visual Studio 2015 Tools for Xamarin – [Stable updater channel](https://developer.xamarin.com/recipes/cross-platform/ide/change_updates_channel/#visualstudio)

{if preview}
* Visual Studio 2017 version 15.5 Preview – Visual Studio Preview Installer
* Visual Studio 2017 for Mac – Beta updater channel
* Visual Studio 2015 Tools for Xamarin – Beta updater channel

#### Requirements
// Only include if there are new requirements needed for the release or features of the release
// List any new requirements for this release such as a new version of Java, Android SDK Tool Version, XCode, Mac Version, etc.

### Feedback

{if non-vsts}
Your feedback is important to us. If there are any problems with this release, check the [{Product} Forums](https://forums.xamarin.com/categories/) and [Xamarin Bugzilla Tracker](https://bugzilla.xamarin.com/query.cgi) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/android) and [report an issue](https://bugzilla.xamarin.com/enter_bug.cgi?product=Android).

{if vsts}
Your feedback is important to us. If there are any problems with this release, check the [{Product} Forums](https://forums.xamarin.com/categories/),
 [Xamarin Bugzilla Tracker](https://bugzilla.xamarin.com/query.cgi), and [Developer Community](https://developercommunity.visualstudio.com/spaces/41/index.html) for existing issues. If you do not find any matching issue, please feel free to [start a new discussion](https://forums.xamarin.com/post/discussion/android) and [report a problem](https://docs.microsoft.com/en-us/visualstudio/ide/how-to-report-a-problem-with-visual-studio-2017).

### Release History

// List out current and previous minor version History
//Example: October 9th, 2017 - Xamarin.Android 8.0.0.33
* {Month} {Day}, {Year} - {Product Name} {version}
* {Month} {Day}, {Year} - {Product Name} {version}
* {Month} {Day}, {Year} - {Product Name} {version}

You can learn more about how we ship our releases in the [Visual Studio 2017 Release Rhythm](https://www.visualstudio.com/en-us/productinfo/vs2017-release-rhythm) document.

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

### Integrated Mono Features/Fixes

{Product} uses [{Mono Version}]() [{commit number}]().
* [{Bugzilla Number}:](https://bugzilla.xamarin.com/) {Title of the bug}

## What's New in this Release
// List out all new features or enhancements that were changed. Include links inline if applicable to docs, etc.
// This summary area is for a short one-liner
* [New Feature is really exciting]()
* [Another new change is awesome]()

//This detailed area is for a longer description per each item
### {Title of Feature or Change}
{Paragraph detailing the feature or change}
{Images if applicable}
{Links to docs or guides "For More on...."}

## Known Issues
// These should be defined as a [KNOWN ISSUE](https://devdiv.visualstudio.com/DevDiv/_wiki?pagePath=%2FXamarin%2FPM-Team%2FRelease-Notes-Reform%2FGuide-to-Release-Notes).
### {Title}
{Paragraph detailing known issue}
{Links to respective bug or devcom item}

## {API Changes / API Diff}
// API Changes are different per products as some products only have one major binding to diff. Others have multiple.
* [{API Change}]()

## Open Source
// Each product may want to word how they manage open source. Feel free to do what you will with this section.

{Product + version} is based on the open-source {product} repositories:
* [{Repository Name}]() 