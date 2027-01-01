# Sourced by every zsh invocation (interactive, non-interactive, scripts) —
# unlike .zshrc, which only runs for interactive shells. XDG vars and history
# location need to apply everywhere, so they live here. Reached via
# $ZDOTDIR, set by the tiny ~/.zshenv stub.
#
# HISTFILE/HISTSIZE/SAVEHIST are reasserted again in .zshrc (see comment
# there) — this copy is what actually applies to non-interactive/script
# shells, which never reach .zshrc.
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
export XDG_CACHE_HOME="${XDG_CACHE_HOME:-$HOME/.cache}"
export XDG_STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"

[[ -d "$XDG_STATE_HOME/zsh" ]] || mkdir -p "$XDG_STATE_HOME/zsh"
HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=50000
SAVEHIST=50000
# Not exported: a Bash started from zsh would use this file too, and could cut it
# down to its own size limit. `+x` also drops an export inherited from the parent.
typeset +x HISTFILE HISTSIZE SAVEHIST

# Keep command-line tool files out of $HOME. The README lists what still stays
# there and how to move existing files. A value already set is kept.
export LESSHISTFILE="${LESSHISTFILE:-$XDG_STATE_HOME/lesshst}"
export NODE_REPL_HISTORY="${NODE_REPL_HISTORY:-$XDG_STATE_HOME/node_repl_history}"
export NPM_CONFIG_CACHE="${NPM_CONFIG_CACHE:-$XDG_CACHE_HOME/npm}"
export NUGET_PACKAGES="${NUGET_PACKAGES:-$XDG_CACHE_HOME/nuget/packages}"
# Linux moves more tools, but only where that hides no existing data.
[[ $OSTYPE != linux* ]] || source "$ZDOTDIR/xdg-linux.zsh"

# Machine-local variables (work project ids, per-machine paths) go in the
# untracked .zshenv.local next to this file, never here: the repo is public.
[[ ! -r "$ZDOTDIR/.zshenv.local" ]] || source "$ZDOTDIR/.zshenv.local"
