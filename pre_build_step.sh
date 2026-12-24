#!/usr/bin/env bash

OS="$(uname -s)"

if [[ $OS != "Linux" && $OS != "linux" ]]; then
    echo "Not creating the symlink on OSTYPE=$OS"
    exit 0
fi

# the problem:
#    on Linux, the GameMaker compiler puts the game's java sources under `%BUILD_CACHE_DIR%/%GAME_DIR%/Android`
#    and the extension sources go under `%BUILD_CACHE_DIR%/%GAME_DIR%/android`. Because Linux filesystems are typically
#    case-sensitive, the sources end up in separate directories, and the extension sources are never included in the compiled program.
#    It's a miracle that this doesn't break the build process, which is probably why this bug is still here
# the solution:
#    create a symlink for `android` that redirects to `Android`

if [[ $YYPLATFORM_name == "Android" || $YYPLATFORM_name == "android" ]]; then
    # idk what "AssetLog" part means but this is just what I need so I'm using this fully expecting a footgun
    TARGET_DIR=$GMAssetLogLoc
    mkdir -p $TARGET_DIR/Android
    if [[ ! -e "$TARGET_DIR/android" ]]; then
        ln -s "$TARGET_DIR/Android" "$TARGET_DIR/android"
    fi
fi