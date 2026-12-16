#!/bin/sh
# Usage: yubikey-present <key name under ~/.ssh>
# Succeeds if the YubiKey holding the key is plugged in, judged by matching
# the text in ~/.ssh/<key>.device (a serial number, or a model name such as
# "YubiKey Bio") against `ykman list`. Kept out of the repository on purpose.
# Also succeeds if the .device file or ykman is missing, so the key is tried.
key="$HOME/.ssh/$1"
[ -f "$key" ] || exit 1
device=$(cat "$key.device" 2>/dev/null) || exit 0
[ -n "$device" ] || exit 0
command -v ykman >/dev/null 2>&1 || exit 0
ykman list 2>/dev/null | grep -qwF -- "$device"
