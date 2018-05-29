**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| ClassKit | [~~b1~~](ClassKit-iOS-xcode9.4-beta1) [PR3853](https://github.com/xamarin/xamarin-macios/pull/3853) <br>  [~~b2~~](ClassKit-iOS-xcode9.4-beta2) [PR4020](https://github.com/xamarin/xamarin-macios/pull/4020) <br>  | - | - | - |
| ~~Metal~~ | [~~b1~~](Metal-iOS-xcode9.4-beta1) *nothing* <br>  | [~~b1~~](Metal-tvOS-xcode9.4-beta1) *nothing* <br>  | - | - |
### HOWTO
* When picking a framework: add your name to the API diff itself, below the framework name. E.g: `## Sebastien`.
* When you create a PR for a given framework please add its number after your name (e.g. `PR3000`). This makes it easier to review the PR (the diff will still be available and we can see progress more accurately.
* When the PR has been merged: empty the entire API diff file and keep the framework line and add the PR URL instead (just the link, no `##`), below the framework name. E.g: `https://github.com/link/to/PR`.
* Finally run `make` to renegerate the table and commit `xcode9/xcode9-Bindings-Status.md` along with your changes (substitute `xcode9` with the current binding season).
### Legend
* There is no new bindings in the frameworks in ~~strikeout~~ (e.g. noise in the headers);
* The bindings are not complete for frameworks in **bold**;
* Bindings are done (does not mean tested or final) for frameworks without text decorations;
