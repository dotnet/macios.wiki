List all local branches, with last modified date and the remote branch
----------

```shell
git for-each-ref refs/heads --sort=committerdate --format='%(color:green) %(align:15) %(committerdate:relative) %(end) %(color:reset) %(align:60)%(refname:short)%(color:red) %(upstream:track)%(end)%(color:blue)%(upstream:short)'
```

Result:

```
> git for-each-ref refs/heads --sort=committerdate --format='%(color:green) %(align:15) %(committerdate:relative) %(end) %(color:reset) %(align:60)%(refname:short)%(color:red) %(upstream:track)%(end)%(color:blue)%(upstream:short)'
  9 months ago    fix-mlaunch-dependencies [ahead 2, behind 2]             rolfbjarne/fix-mlaunch-dependencies
  9 months ago    fix-mlaunch-dependencies-take2 [ahead 1]                 rolfbjarne/fix-mlaunch-dependencies-take2
  8 months ago    debug-secure-service                                     rolfbjarne/debug-secure-service
  7 months ago    watchos-debugging-on-device [ahead 6, behind 3]          rolfbjarne/watchos-debugging-on-device2
  5 months ago    extension-observation [ahead 28, behind 6]               rolfbjarne/extension-observation
  4 months ago    launch-stability                                         rolfbjarne/launch-stability
  3 months ago    listdev-extra-data                                       rolfbjarne/listdev-extra-data
  8 weeks ago     xcode8.3-fixes [ahead 1]                                 rolfbjarne/xcode8.3-fixes
  7 weeks ago     bug50419 [ahead 1]                                       rolfbjarne/bug50419
  4 weeks ago     stop-observing                                           rolfbjarne/stop-observing
  3 weeks ago     print-simulator-exit-code                                rolfbjarne/print-simulator-exit-code
  9 days ago      master [behind 7]                                        origin/master
```
    