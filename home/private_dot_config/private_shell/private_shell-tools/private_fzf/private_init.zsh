#!/usr/bin/env sh
# shellcheck shell=zsh

# fzf itself is set up by the OMZ fzf plugin; this file only moves its keys.
# Ctrl+T belongs to the terminal (new tab), so fzf files use Ctrl+F.
# Ctrl+R belongs to atuin, so fzf history search gets no key.
function shell_bind_fzf_keys() {
  (( $+widgets[fzf-file-widget] )) || return
  local keymap
  for keymap in emacs viins vicmd; do
    bindkey -M "$keymap" '^F' fzf-file-widget
  done
  # Give vi normal mode its Ctrl+R redo back from fzf history.
  [[ $(bindkey -M vicmd '^R') == *fzf-history-widget ]] && bindkey -M vicmd '^R' redo
}
shell_bind_fzf_keys
# zsh-vi-mode initializes lazily and can replace startup bindings.
zvm_after_init_commands+=(shell_bind_fzf_keys)
