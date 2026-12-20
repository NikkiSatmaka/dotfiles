#!/usr/bin/env sh
# shellcheck shell=zsh

command -v atuin >/dev/null 2>&1 &&
eval "$(atuin init zsh)"

# Atuin owns Ctrl+R. Bind it again after zsh-vi-mode starts, since that can reset keys.
# vicmd is left alone so Ctrl+R stays vi redo in normal mode.
function shell_bind_atuin_keys() {
  (( $+widgets[atuin-search] )) || return
  bindkey -M emacs '^R' atuin-search
  (( $+widgets[atuin-search-viins] )) &&
    bindkey -M viins '^R' atuin-search-viins ||
    bindkey -M viins '^R' atuin-search
}
shell_bind_atuin_keys
zvm_after_init_commands+=(shell_bind_atuin_keys)
