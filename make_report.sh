#!/usr/bin/env bash

TARGET_BIN=assets/qagamei386.so
BUILD_BIN=ra3-sdk/build/qagamei386.so

SYMBOLS=()
TOTAL_SYMBOLS=0
GOOD_SYMBOLS=0
WHITELIST=

REPORT=0

diff_symbol() {
  local SYM=$1

  if ! [ -z "${WHITELIST}" ]; then
    if ! grep -Fxq "$SYM" $WHITELIST; then
      return
    fi
  fi

  objdump --no-addresses --no-show-raw-insn --disassemble=$SYM $TARGET_BIN | grep -v "file format\|Disassembly of section\|^$" >/tmp/target_asm
  objdump --no-addresses --no-show-raw-insn --disassemble=$SYM $BUILD_BIN | grep -v "file format\|Disassembly of section\|^$" >/tmp/build_asm

  local PADDING=$(printf %40s)
  local PADDED=$SYM$PADDING
  local TARGET_CRC="MISSING"
  local BUILD_CRC="MISSING"

  if [ -s /tmp/target_asm ]; then
    TARGET_CRC=$(cat /tmp/target_asm | md5sum | cut -d ' ' -f 1)
  fi

  if [ -s /tmp/build_asm ]; then
    BUILD_CRC=$(cat /tmp/build_asm | md5sum | cut -d ' ' -f 1)
  fi

  if [[ "$TARGET_CRC" == "MISSING" ]] && [[ "$BUILD_CRC" == "MISSING" ]]; then
    echo -e "\e[31m\u274c ${PADDED:0:40}\e[0m \e[33mmissing from both\e[0m"
  elif [[ "$TARGET_CRC" == "MISSING" ]]; then
    echo -e "\e[31m\u274c ${PADDED:0:40}\e[0m \e[33mmissing from target\e[0m"
  elif [[ "$BUILD_CRC" == "MISSING" ]]; then
    echo -e "\e[31m\u274c ${PADDED:0:40}\e[0m \e[33mmissing from build\e[0m"
  elif [[ "$TARGET_CRC" == "$BUILD_CRC" ]]; then
    echo -e "\e[32m\u2713  ${PADDED:0:40}\e[0m $BUILD_CRC"

    GOOD_SYMBOLS=$((GOOD_SYMBOLS + 1))
  else
    echo -e "\e[31m\u274c ${PADDED:0:40}\e[0m $BUILD_CRC"

    if [ $REPORT -eq 0 ]; then
      diff --old-line-format=$'\e[0;33m< %L\e[0m'      \
           --new-line-format=$'\e[0;31m> %L\e[0m'      \
           --unchanged-group-format=$'\e[0;32m%=\e[0m' \
           /tmp/target_asm /tmp/build_asm
    fi
  fi

  TOTAL_SYMBOLS=$((TOTAL_SYMBOLS + 1))
}

while [[ $# -gt 0 ]]; do
  case $1 in
    -w|--whitelist)
      WHITELIST="$2"
      shift
      shift
      ;;
    -*|--*)
      echo "Unknown option $1"
      exit 1
      ;;
    *)
      SYMBOLS+=("$1")
      shift
      ;;
  esac
done

if [ ${#SYMBOLS[@]} -eq 0 ]; then
  nm --defined-only --numeric-sort assets/qagamei386.so | grep -i " t " | cut -d ' ' -f 3- >/tmp/target_syms
  nm --defined-only --numeric-sort ra3-sdk/build/qagamei386.so | grep -i " t " | cut -d ' ' -f 3- >/tmp/build_syms
  cat /tmp/target_syms /tmp/build_syms | awk '!x[$0]++' >/tmp/all_syms

  readarray -t SYMBOLS </tmp/all_syms

  REPORT=1
fi

for SYM in "${SYMBOLS[@]}"; do
  diff_symbol $SYM 0
done

if [ $REPORT -eq 1 ]; then
  echo "$GOOD_SYMBOLS/$TOTAL_SYMBOLS symbols matched"
fi
