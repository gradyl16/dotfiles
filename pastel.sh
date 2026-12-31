#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

accents=(
  f2d5cf:f5e0dc eebebe:f2cdcd f4b8e4:f5c2e7 ca9ee6:cba6f7
  e78284:f38ba8 ea999c:eba0ac ef9f76:fab387 e5c890:f9e2af
  a6d189:a6e3a1 81c8be:94e2d5 99d1db:89dceb 85c1dc:74c7ec
  8caaee:89b4fa babbf1:b4befe
)

find_args=() sed_args=()
for pair in "${accents[@]}"; do
  from=${pair%:*} to=${pair#*:}
  printf -v from_rgb '%d,%d,%d' "0x${from:0:2}" "0x${from:2:2}" "0x${from:4:2}"
  printf -v to_rgb '%d,%d,%d' "0x${to:0:2}" "0x${to:2:2}" "0x${to:4:2}"
  find_args+=(-e "$from" -e "\\b$from_rgb\\b")
  sed_args+=(-e "s/$from/$to/Ig" -e "s/\\b$from_rgb\\b/$to_rgb/g")
done

mapfile -t files < <(git grep --untracked -lIiE "${find_args[@]}" -- \
  ':!pastel.sh' ':!.config/zellij/themes')

if ((${#files[@]} == 0)); then
  echo "already pastel"
  exit 0
fi
sed -i "${sed_args[@]}" "${files[@]}"
printf 'pastel: %s\n' "${files[@]}"
