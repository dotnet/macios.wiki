The **xamarin-macios** wiki is where we keep our documents (release notes, Xcode diff, etc) about **Xamarin.iOS & Xamarin.Mac**.

### Contributing

You already reached our wiki! So you might already know that Xamarin's SDK are open sourced and that you can contribute to them. Some useful resources to help you are:

* our [Gitter chat channel](https://gitter.im/xamarin/xamarin-macios)

Those resources are exclusively available to help you contributing to the Xamarin.iOS/Mac SDKs.

To start contributing, please follow our [How to Contribute](https://github.com/xamarin/xamarin-macios/wiki/How-to-Contribute) documentation.

### Release Notes

Here we keep notes of items to mentioned in future release notes for upcoming releases. 

* [d16-0](https://github.com/xamarin/xamarin-macios/wiki/d16-0-notes)
* [xcode10.2](https://github.com/xamarin/xamarin-macios/wiki/xcode102-notes)
* [template](https://github.com/xamarin/xamarin-macios/wiki/release-notes-template)

Found a typo ? an undocumented new feature ? or a missing bug fix reference ? just create a PR and we'll merge it after review.

Release notes for published versions (alpha / beta or stable channels) can be found on our web site:

* [Xamarin.iOS Release Notes](https://docs.microsoft.com/xamarin/ios/release-notes/)
* [Xamarin.Mac Release Notes](https://docs.microsoft.com/xamarin/mac/release-notes/)

#### Downloading a build

You can now download Xamarin.iOS and Xamarin.Mac packages directly from our build bots. They are provided **as-is** and **no** QA or other validations were done on those builds (e.g. builds that failed internal tests are also published)

If you go to our [commits page](https://github.com/xamarin/xamarin-macios/commits/master) you should be able to see a green checkmark (✔) or a red cross mark (✘) at the right side of the committer's handle. If you click the checkmark (it's usually best to use builds with green checkmarks, but in some cases there may be none, in which case you can likely use builds with red checkmarks as well) you should see a details link which will provide download links for both Xamarin.iOS and Xamarin.Mac packages for that specific commit. Once in a while a commit may not have associated builds (this can occur both for red and green builds) - just try a different commit.

On the [commits page](https://github.com/xamarin/xamarin-macios/commits/master) you can also select different branches, which can include release branches (d16-0) and Xcode support branches (xcode10.2), to download the latest build from.

You can learn more about our milestones (15.x, 16.x) and how we ship our releases in the [Visual Studio Release Rhythm](https://docs.microsoft.com/en-us/visualstudio/productinfo/release-rhythm) document.

#### Expectations

[What to expect during Xcode Summer beta](https://github.com/xamarin/xamarin-macios/wiki/Xcode-Summer-Expectations)

