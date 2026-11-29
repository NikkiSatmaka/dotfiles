#!/usr/bin/env bash
# shellcheck shell=bash disable=SC1090,SC1091,SC2034

# GUI apps (AppImages, desktop launchers) inherit PATH from the login session,
# not from the interactive `mise activate`, so expose tools through shims.
command -v mise >/dev/null 2>&1 &&
  eval "$(mise activate bash --shims)"
