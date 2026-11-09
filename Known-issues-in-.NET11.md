This document lists known issues in the SDKs.

### CoreCLR app size can be larger than with Mono

Some apps are larger with .NET 11 CoreCLR than with .NET 10 Mono. We're working on reducing app size, but every project is different—if you can share your source code, feel free to file an issue and we'll gladly take a look.

Reference: https://github.com/dotnet/macios/issues/26707

### Large ReadyToRun images in simulator builds

Simulator builds do not strip native symbols by default. For large apps, native symbols in the ReadyToRun image can make simulator builds much larger and slower to deploy, even in Release builds.

Set [`NoSymbolStrip=false`](https://learn.microsoft.com/dotnet/ios/building-apps/build-properties#nosymbolstrip) to strip these symbols and reduce app size, at the cost of having fewer symbols in simulator crash reports.

Reference: https://github.com/dotnet/macios/issues/26455
