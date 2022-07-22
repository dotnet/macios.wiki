# This script makes it easy to claim every platform (iOS, macOS, tvOS, watchOS)' 

# Requires fd (or a PR to make it work with find)
# brew install fd

FRAMEWORK=Foundation

# Could also be a specific beta: xcode13.0/beta2
RELEASE=xcode13.0

NAME=yourname

fd ^$FRAMEWORK $RELEASE -X sed -i '' "2s/.*/## $NAME/"
