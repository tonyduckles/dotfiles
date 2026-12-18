# ~/.bash_profile: executed by bash(1) for login shells.

umask 022
if [ -f ~/.bashrc ]; then
  source ~/.bashrc
fi

# Set mintty color-palette
if [ "$UNAME" = "Cygwin" ]; then
  source ~/.config/mintty/colors/solarized-ansi.sh
fi

# keychain
keychain=$(type -P keychain)
test -n "$keychain" && \
  test -z "$SUDO_USER" && {
  ids=""
  test -f ~/.ssh/id_rsa && ids="$ids id_rsa"
  test -f ~/.ssh/id_ed25519 && ids="$ids id_ed25519"
  if [ -n "$ids" ]; then
    # keychain is slow (~100ms), so reuse its cached agent if that agent is
    # alive and has keys loaded; only fall back to keychain otherwise.
    source ~/.keychain/$HOSTNAME-sh > /dev/null 2>&1
    if ! ssh-add -l > /dev/null 2>&1; then
      eval `$keychain -q $ids`
      source ~/.keychain/$HOSTNAME-sh > /dev/null
    fi
  fi
  unset ids
}
unset keychain
