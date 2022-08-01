# This script makes it easy to claim every platform (iOS, macOS, tvOS, watchOS)' 

# Requires fd (or a PR to make it work with find)
# brew install fd

FRAMEWORK=Foundation

# Could also be a specific beta: xcode13.0/beta2
RELEASE=xcode14.0

# What person/URL should be put on the 2nd line
OWNER=https://github.com/xamarin/xamarin-macios/pull/15579/

# Should clear claimed files of their diffs
CLEAR=true

fd ^$FRAMEWORK $RELEASE -x ./support/claim.csharp $OWNER $CLEAR