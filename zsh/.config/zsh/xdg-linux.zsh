# XDG settings applied on Linux only; sourced by .zshenv.
#
# Many of these folders hold keys, logins or installed toolchains, so a setting
# applies only when it cannot hide anything: the new location already exists, or
# nothing is at the old one. A variable that is already set is left alone.

# usage: _xdg VARIABLE new-location old-location...
_xdg() {
  local var=$1 new=$2 old
  shift 2
  [[ -z ${(P)var} ]] || return 0
  if [[ ! -e $new ]]; then
    for old; do
      [[ ! -e $old ]] || return 0
    done
  fi
  export "$var=$new"
}

# Rust
_xdg CARGO_HOME             $XDG_DATA_HOME/cargo           $HOME/.cargo
_xdg RUSTUP_HOME            $XDG_DATA_HOME/rustup          $HOME/.rustup
# JVM, .NET and code analysis. DOTNET_CLI_HOME also moves NuGet.Config.
_xdg GRADLE_USER_HOME       $XDG_DATA_HOME/gradle          $HOME/.gradle
_xdg DOTNET_CLI_HOME        $XDG_DATA_HOME/dotnet          $HOME/.dotnet $HOME/.nuget/NuGet
_xdg SONARLINT_USER_HOME    $XDG_DATA_HOME/sonarlint       $HOME/.sonarlint
# adb keeps its keys in ~/.android even with this set (seen with adb 37.0.1).
_xdg ANDROID_USER_HOME      $XDG_DATA_HOME/android         $HOME/.android
# Containers, Kubernetes and Azure
# Rootless Docker keeps daemon.json in ~/.config/docker, so that folder alone
# does not mean the client moved there. Its config.json does.
[[ -e $HOME/.docker && ! -e $XDG_CONFIG_HOME/docker/config.json ]] ||
  _xdg DOCKER_CONFIG        $XDG_CONFIG_HOME/docker        $HOME/.docker
_xdg KUBECONFIG             $XDG_CONFIG_HOME/kube/config   $HOME/.kube
_xdg KUBECACHEDIR           $XDG_CACHE_HOME/kube           $HOME/.kube
_xdg AZURE_CONFIG_DIR       $XDG_DATA_HOME/azure           $HOME/.azure
_xdg AZURE_DEVOPS_CACHE_DIR $XDG_CACHE_HOME/azure-devops   $HOME/.azure-devops
# Other tools
_xdg GNUPGHOME              $XDG_DATA_HOME/gnupg           $HOME/.gnupg
_xdg NPM_CONFIG_USERCONFIG  $XDG_CONFIG_HOME/npm/npmrc     $HOME/.npmrc
_xdg TERMINFO               $XDG_DATA_HOME/terminfo        $HOME/.terminfo
_xdg PYTHON_HISTORY         $XDG_STATE_HOME/python_history $HOME/.python_history  # Python 3.13+

unfunction _xdg

# gpg only creates its default home by itself, and wants it to be private.
if (( $+commands[gpg] )) && [[ $GNUPGHOME == $XDG_DATA_HOME/gnupg && ! -d $GNUPGHOME ]]; then
  mkdir -p -m 700 $GNUPGHOME
fi

# Programs installed with `cargo install` and `dotnet tool install -g`.
typeset -U path
[[ $CARGO_HOME != $XDG_DATA_HOME/cargo ]] || path=($CARGO_HOME/bin $path)
[[ $DOTNET_CLI_HOME != $XDG_DATA_HOME/dotnet ]] || path+=($DOTNET_CLI_HOME/.dotnet/tools)
