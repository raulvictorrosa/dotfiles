#!/usr/bin/env zsh
# Checks the rules in zsh/.config/zsh/xdg-linux.zsh against temporary HOMEs.
# Runs on macOS and Linux: zsh tests/xdg-linux.test.zsh

script=${0:A:h:h}/zsh/.config/zsh/xdg-linux.zsh
tmp=$(mktemp -d) || exit 1
trap 'rm -rf $tmp' EXIT
failed=0

# usage: run home 'zsh code' [VARIABLE=value...]
run() {
  local home=$1 code=$2
  shift 2
  env -i HOME=$home PATH=/usr/bin:/bin XDG_CONFIG_HOME=$home/.config \
    XDG_DATA_HOME=$home/.local/share XDG_CACHE_HOME=$home/.cache \
    XDG_STATE_HOME=$home/.local/state "$@" zsh -f -c "source $script; $code"
}

# usage: check description actual expected
check() {
  [[ $2 == "$3" ]] && return
  print -u2 "FAIL $1: got '$2', expected '$3'"
  failed=1
}

new=$tmp/new
mkdir -p $new
check 'new machine uses XDG' "$(run $new 'print $CARGO_HOME')" $new/.local/share/cargo
check 'cargo bin is first in PATH' "$(run $new 'print $path[1]')" $new/.local/share/cargo/bin

old=$tmp/old
mkdir -p $old/.cargo $old/.kube $old/.nuget/NuGet
touch $old/.npmrc
check 'old folder is kept' "$(run $old 'print ${CARGO_HOME-unset}')" unset
check 'old file is kept' "$(run $old 'print ${NPM_CONFIG_USERCONFIG-unset}')" unset
check 'old kube folder keeps both' "$(run $old 'print ${KUBECONFIG-unset} ${KUBECACHEDIR-unset}')" 'unset unset'
check 'old NuGet.Config blocks DOTNET_CLI_HOME' "$(run $old 'print ${DOTNET_CLI_HOME-unset}')" unset
check 'PATH is untouched' "$(run $old 'print $PATH')" /usr/bin:/bin

mkdir -p $old/.local/share/cargo
check 'new folder wins once it exists' "$(run $old 'print $CARGO_HOME')" $old/.local/share/cargo

check 'a value already set is kept' "$(run $new 'print $CARGO_HOME' CARGO_HOME=/opt/cargo)" /opt/cargo

docker=$tmp/docker
mkdir -p $docker/.docker $docker/.config/docker
check 'a Docker folder without config.json hides nothing' "$(run $docker 'print ${DOCKER_CONFIG-unset}')" unset
touch $docker/.config/docker/config.json
check 'Docker moves once config.json is there' "$(run $docker 'print $DOCKER_CONFIG')" $docker/.config/docker

# .zshenv itself: zsh reads it from ZDOTDIR.
check '.zshenv keeps a value already set' \
  "$(env -i HOME=$new PATH=/usr/bin:/bin ZDOTDIR=${script:h} NUGET_PACKAGES=/opt/nuget zsh -c 'print $NUGET_PACKAGES')" \
  /opt/nuget

(( failed )) && exit 1
print 'xdg-linux.zsh: all checks passed'
