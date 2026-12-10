#!/bin/sh

# xclip and xsel replacement for WSL and Git BASH (installed as clip.sh, xclip and xsel)
# usage:
#     xsel -o
#     xsel -i
# From https://www.reddit.com/r/neovim/comments/fyj7mp/neovim_in_wsl_copy_to_windows_clipboard/fn241ig/

if command -v pwsh.exe >/dev/null 2>&1; then
  pwsh="pwsh.exe"
elif command -v powershell.exe >/dev/null 2>&1; then
  pwsh="powershell.exe"
else
  echo "${0##*/}: neither pwsh.exe nor powershell.exe found" >&2
  exit 1
fi
pwsh="$pwsh -NoProfile -NoLogo -NonInteractive"

for i in "$@"
do
  case "$i" in
    (-o|--output|-out)
      # shellcheck disable=SC2086
      $pwsh -command Get-Clipboard | sed 's/\r$//' | head -c -1
      exit 0
      ;;
    (-i|--input|-in)
      # instead of
      #   tee <&0 | clip.exe
      # remove the appended newline by:
      # shellcheck disable=SC2086,SC2016
      $pwsh -command '($input | Out-String -Stream) -join "`r`n" | Set-Clipboard'
      exit
      ;;
  esac
done

echo "${0##*/}: pass -i/-in/--input or -o/-out/--output" >&2
exit 1
