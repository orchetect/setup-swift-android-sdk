#!/bin/bash

# sdk-info.sh
# setup-swift-android-sdk • https://github.com/orchetect/setup-swift-android-sdk
# © 2026 Steffan Andrews • Licensed under MIT Licens

# Inputs used:
# - SWIFT_VERSION    Swift short version (ie: "6.3")

# Step outputs produced:
# - sdk-id           SDK ID
# - sdk-url          SDK URL
# - sdk-checksum     SDK checksum

# Validate Swift version
if [ -z $SWIFT_VERSION ]; then echo "⛔️ Error: Swift version is empty."; exit 1; fi

# Output diagnostic info.
echo "Using Swift version $SWIFT_VERSION"

# Determine parameters for the given Swift version.
# Data taken from: https://www.swift.org/install/linux/
# These values are hard-coded here, as there is no viable way to retrieve historical data from Swift's server at this time. 
# Hopefully it's possible in future.
case $SWIFT_VERSION in
  6.3)
    SDK_ID="swift-6.3-RELEASE_android"
    SDK_URL="https://download.swift.org/swift-6.3-release/android-sdk/swift-6.3-RELEASE/swift-6.3-RELEASE_android.artifactbundle.tar.gz"
    SDK_CHECKSUM="2f2942c4bcea7965a08665206212c66991dabe23725aeec7c4365fc91acad088" ;;
  6.3.1)
    SDK_ID="swift-6.3.1-RELEASE_android"
    SDK_URL="https://download.swift.org/swift-6.3.1-release/android-sdk/swift-6.3.1-RELEASE/swift-6.3.1-RELEASE_android.artifactbundle.tar.gz"
    SDK_CHECKSUM="8193a4e96538635131a154736c8896fba0e5a1c30e065524f00ed78719bac35a" ;;
  6.3.2)
    SDK_ID="swift-6.3.2-RELEASE_android"
    SDK_URL="https://download.swift.org/swift-6.3.2-release/android-sdk/swift-6.3.2-RELEASE/swift-6.3.2-RELEASE_android.artifactbundle.tar.gz"
    SDK_CHECKSUM="939e933549d12d28f2e0bf71019d734d309859e9773c572657ce565a81f85d68" ;;
  6.3.3)
    SDK_ID="swift-6.3.3-RELEASE_android"
    SDK_URL="https://download.swift.org/swift-6.3.3-release/android-sdk/swift-6.3.3-RELEASE/swift-6.3.3-RELEASE_android.artifactbundle.tar.gz"
    SDK_CHECKSUM="d160cc3206dd1886dae3fef2337af5e25ec034692cd0ec225721c56cc69da7f5" ;;
  6.4 | 6.4.0)
    SDK_ID="swift-6.4.0-RELEASE_android"
    SDK_URL="https://download.swift.org/swift-6.4.0-release/android-sdk/swift-6.4.0-RELEASE/swift-6.4.0-RELEASE_android.artifactbundle.tar.gz"
    SDK_CHECKSUM="21fb555122a3d801ad943d48df7ebffdd8824de61c25c180bb792d3edaee0b43" ;;
  6.4.1)
    SDK_ID="swift-6.4.1-RELEASE_android"
    SDK_URL="https://download.swift.org/swift-6.4.1-release/android-sdk/swift-6.4.1-RELEASE/swift-6.4.1-RELEASE_android.artifactbundle.tar.gz"
    SDK_CHECKSUM="a356b79f8f1daa6ae3a66f4c556966ca20c0208b3659805cf30a83a0a31d6772" ;;
  6.4.2)
    SDK_ID="swift-6.4.2-RELEASE_android"
    SDK_URL="https://download.swift.org/swift-6.4.2-release/android-sdk/swift-6.4.2-RELEASE/swift-6.4.2-RELEASE_android.artifactbundle.tar.gz"
    SDK_CHECKSUM="4d6ad63ea74becd58e123ff58b1b48c3be5ec0db0dff0ea5abe37ac007dd3233" ;;
  6.4.3)
    SDK_ID="swift-6.4.3-RELEASE_android"
    SDK_URL="https://download.swift.org/swift-6.4.3-release/android-sdk/swift-6.4.3-RELEASE/swift-6.4.3-RELEASE_android.artifactbundle.tar.gz"
    SDK_CHECKSUM="a78839edf4ec161e03b9f1e22a0ef94e565ece3f3ce5c03e3c79246c6b71f0a9" ;;
  6.4.4)
    SDK_ID="swift-6.4.4-RELEASE_android"
    SDK_URL="https://download.swift.org/swift-6.4.4-release/android-sdk/swift-6.4.4-RELEASE/swift-6.4.4-RELEASE_android.artifactbundle.tar.gz"
    SDK_CHECKSUM="02cbb6152920de71709c135d21e4b6797ee136825f834ed68396246f4a20f770" ;;
  *)
    echo "⛔️ Error: Unhandled Swift version: $SWIFT_VERSION. Please update script with URL and checksum for this version."
    exit 1 ;;
esac

# Output diagnostic info.
echo "SDK ID: $SDK_ID"
echo "SDK URL: $SDK_URL"
echo "SDK checksum: $SDK_CHECKSUM"

# Set output variables.
echo "id=$(echo $SDK_ID)" >> $GITHUB_OUTPUT
echo "url=$(echo $SDK_URL)" >> $GITHUB_OUTPUT
echo "checksum=$(echo $SDK_CHECKSUM)" >> $GITHUB_OUTPUT
