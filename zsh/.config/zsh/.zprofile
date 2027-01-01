# Homebrew on Apple Silicon. Skipped where it is not installed, Linux included.
[[ ! -x /opt/homebrew/bin/brew ]] || eval "$(/opt/homebrew/bin/brew shellenv)"
