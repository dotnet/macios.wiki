**Do not directly modify the following table (it's generated) or the script (without discussions)**

| framework | iOS | tvOS | watchOS | macOS |
| ------------- | ------------- | ------------- | ------------- | ------------- |
| **CoreTelephony** | [b1](CoreTelephony-iOS-xcode10.1-beta1) **???** <br>  | - | - | - |
| **GameController** | [b1](GameController-iOS-xcode10.1-beta1) **???** <br>  | [b1](GameController-tvOS-xcode10.1-beta1) **???** <br>  | - | - |
| **vecLib** | [b1](vecLib-iOS-xcode10.1-beta1) **???** <br>  | [b1](vecLib-tvOS-xcode10.1-beta1) **???** <br>  | [b1](vecLib-watchOS-xcode10.1-beta1) **???** <br>  | - |
### HOWTO
* When picking a framework: add your name to the API diff itself, below the framework name. E.g: `## Sebastien`.
* When you create a PR for a given framework please add its number after your name (e.g. `PR3000`). This makes it easier to review the PR (the diff will still be available and we can see progress more accurately.
* When the PR has been merged: empty the entire API diff file and keep the framework line and add the PR URL instead (just the link, no `##`), below the framework name. E.g: `https://github.com/link/to/PR`.
* Finally run `make` to renegerate the table and commit `xcode9/xcode9-Bindings-Status.md` along with your changes (substitute `xcode9` with the current binding season).
### Legend
* There is no new bindings in the frameworks in ~~strikeout~~ (e.g. noise in the headers);
* The bindings are not complete for frameworks in **bold**;
* Bindings are done (does not mean tested or final) for frameworks without text decorations;
